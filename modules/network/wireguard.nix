{
  config,
  lib,
  pkgs,
  ...
}:

let
  interface = "wg-home";
  service = "wireguard-${interface}";
  unit = "${service}.service";

  dnsServer = "10.10.143.20";
  dnsDomains = [ "jarodhayes.net" ];

  # Restart the tunnel when the last handshake is older than this.
  staleSeconds = 180;
in
{
  networking.wireguard.interfaces.${interface} = {
    ips = [ "10.224.87.3/32" ];
    mtu = 1412;
    privateKeyFile = "/etc/wireguard/home.key";

    peers = [
      {
        name = "firewalla";
        publicKey = "QzmIax1LXLjUd8cRhcDGcB9tp6n5tO38FB0TVd43+Ro=";
        endpoint = "dewxv8uw01q.d.firewalla.org:61524";
        allowedIPs = [ "10.10.143.0/24" ];
        persistentKeepalive = 25;
        dynamicEndpointRefreshSeconds = 60;
      }
    ];

    postSetup = ''
      ${config.systemd.package}/bin/resolvectl dns ${interface} ${dnsServer}
      ${config.systemd.package}/bin/resolvectl domain ${interface} ${
        lib.concatMapStringsSep " " (d: "~${d}") dnsDomains
      }
      ${config.systemd.package}/bin/resolvectl default-route ${interface} false
    '';
  };

  # Tell NetworkManager to ignore the interface
  networking.networkmanager.unmanaged = [ interface ];

  systemd.services.${service} = {
    unitConfig.StartLimitIntervalSec = 0;
    serviceConfig = {
      Restart = "on-failure";
      RestartSec = 60;
    };
  };

  # Restart tunnel when handshake goes stale
  systemd.services."${interface}-watchdog" = {
    description = "Restart WireGuard ${interface} when its handshake goes stale";
    after = [ unit ];
    path = [
      pkgs.coreutils
      pkgs.wireguard-tools
      config.systemd.package
    ];
    serviceConfig.Type = "oneshot";
    script = ''
      last=$(wg show ${interface} latest-handshakes 2>/dev/null | cut -f2 | sort -n | tail -n1)
      age=$(( $(date +%s) - ''${last:-0} ))
      if [ "$age" -gt ${toString staleSeconds} ]; then
        echo "Last handshake ''${age}s ago, restarting ${unit}"
        systemctl restart ${unit}
      fi
    '';
  };

  systemd.timers."${interface}-watchdog" = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "2min";
      OnUnitActiveSec = "1min";
    };
  };
}
