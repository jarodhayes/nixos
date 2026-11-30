# Desktop apps that need system-level integration (firewall ports, native messaging).
# Plain user apps belong in home/packages.nix instead.
{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs.deskflow
    pkgs.rustdesk-flutter
  ];

  # firefoxpwa itself is installed by home-manager (home/firefoxpwa.nix)
  programs.firefox = {
    enable = true;
    package = pkgs-unstable.firefox;
    nativeMessagingHosts.packages = [ pkgs-unstable.firefoxpwa ];
  };

  networking.firewall = {
    allowedTCPPorts = [
      24800 # deskflow
      21118 # rustdesk
    ];
    allowedUDPPorts = [
      21118 # rustdesk
    ];
  };
}
