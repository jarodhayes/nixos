# System (NixOS) modules. Add new files here explicitly.
{ ... }:

{
  imports = [
    ./core/locale.nix
    ./core/nix.nix
    ./core/shell.nix
    ./core/ssh-agent.nix
    ./core/users.nix

    ./desktop/apps.nix
    ./desktop/audio.nix
    ./desktop/fonts.nix
    ./desktop/plasma.nix
    ./desktop/printing.nix

    ./network/cloudflared.nix
    ./network/firewall.nix
    ./network/netbird.nix
    ./network/networkmanager.nix
    ./network/openssh.nix
    ./network/resolved.nix
    ./network/wireguard.nix
    ./network/zerotier.nix

    ./services/containers.nix
    ./services/docker.nix
    ./services/rclone-drive.nix
  ];
}
