{ pkgs-unstable, ... }:

let
  # root:root 0600, outside the repo. A string (not a path) so it stays out of the Nix store.
  tokenFile = "/etc/secrets/cloudflared/token";
in
{
  systemd.services.cloudflared-tunnel = {
    description = "Cloudflare Tunnel";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      LoadCredential = "token:${tokenFile}";
      ExecStart = "${pkgs-unstable.cloudflared}/bin/cloudflared tunnel --no-autoupdate run --token-file \${CREDENTIALS_DIRECTORY}/token";
      DynamicUser = true;
      Restart = "always";
      RestartSec = 5;
    };
  };
}
