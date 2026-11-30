{ pkgs-unstable, ... }:

{
  services.netbird = {
    useRoutingFeatures = "both";
    package = pkgs-unstable.netbird;
    clients.pdxa = {
      autoStart = true;
      openFirewall = true;
      openInternalFirewall = true;
      port = 51923;
      login = {
        enable = true;
        setupKeyFile = "/etc/netbird/setup-key";
      };
    };
  };
}
