{ lib, ... }:

{
  imports = [
    ./firefoxpwa.nix
    ./git.nix
    ./packages.nix
    ./ssh-agent.nix
    ./ssh.nix
    ./syncthing.nix
    ./vscode.nix
    ./zsh.nix
  ];

  home.username = lib.mkDefault "jarod";
  home.homeDirectory = lib.mkDefault "/home/jarod";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
