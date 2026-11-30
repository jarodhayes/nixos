{ config, lib, ... }:

let
  cfg = config.virtualisation.oci-containers;

  # Registry token and env files: root:root 0600, outside the repo.
  # Strings (not paths) so they stay out of the Nix store.
  secrets = "/etc/secrets/containers";

  # Docker only creates its built-in networks, everything else needs a unit
  userNetworks =
    container:
    lib.subtractLists [
      "bridge"
      "host"
      "none"
    ] container.networks;
  networkService = name: "docker-network-${name}";
in
{
  virtualisation.oci-containers = {
    backend = "docker";

    containers = {
      caddy = {
        image = "ghcr.io/pdxaromatics/caddy:latest";
        login = {
          registry = "quay.io";
          username = "jarodpdxa+jarod-workstation";
          passwordFile = "${secrets}/quay.io-token";
        };
        environmentFiles = [ "${secrets}/caddy.env" ];
        networks = [ "caddy" ];
        ports = [
          "0.0.0.0:80:80/tcp"
          "0.0.0.0:443:443/tcp"
          "0.0.0.0:443:443/udp"
        ];
        volumes = [
          "caddy:/data"
          "/var/run/docker.sock:/var/run/docker.sock:ro"
        ];
        extraOptions = [ "--add-host=host.docker.internal:host-gateway" ];
      };

      unifi = {
        image = "lscr.io/linuxserver/unifi-network-application:latest";
        dependsOn = [ "unifi-db" ];
        environmentFiles = [ "${secrets}/unifi.env" ];
        networks = [
          "caddy"
          "unifi"
        ];
        ports = [
          "3478:3478/udp"
          "10001:10001/udp"
          "8080:8080"
          "1900:1900/udp"
          "8843:8843"
          "8880:8880"
          "6789:6789"
          "5514:5514/udp"
        ];
        volumes = [ "unifi_config:/config" ];
        labels = {
          "caddy" = "unifi.pdxaromatics.com";
          "caddy.reverse_proxy" = "{{upstreams 8443}}";
          "caddy.reverse_proxy.transport" = "http";
          "caddy.reverse_proxy.transport.tls" = "";
          "caddy.reverse_proxy.transport.tls_insecure_skip_verify" = "";
          "caddy.import" = "use_tls_acme_cloudflare";
        };
      };

      unifi-db = {
        image = "mongo:7";
        environmentFiles = [
          "${secrets}/unifi-db.env"
        ];
        networks = [ "unifi" ];
        volumes = [
          "unifi_data:/data/db"
          "unifi_dbconfig:/data/configdb"
          "${../../containers/unifi/init-mongo.sh}:/docker-entrypoint-initdb.d/init-mongo.sh:ro"
        ];
      };
    };
  };

  systemd.services =
    lib.genAttrs' (lib.unique (lib.concatMap userNetworks (lib.attrValues cfg.containers))) (
      name:
      lib.nameValuePair (networkService name) {
        description = "Docker network ${name}";
        after = [
          "docker.service"
          "docker.socket"
        ];
        path = [ config.virtualisation.docker.package ];
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
        script = ''
          docker network inspect ${name} >/dev/null 2>&1 || docker network create ${name}
        '';
      }
    )
    // lib.mapAttrs' (
      _: container:
      lib.nameValuePair container.serviceName rec {
        after = map (name: "${networkService name}.service") (userNetworks container);
        requires = after;
        # Match compose's `restart: unless-stopped`, the module default is on-failure
        serviceConfig.Restart = lib.mkForce "always";
      }
    ) cfg.containers;
}
