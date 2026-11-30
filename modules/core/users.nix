# User accounts. The user's home-manager config is wired up in flake.nix.
{ pkgs-unstable, ... }:

{
  users = {
    groups.jarod = {
      name = "jarod";
      gid = 1000;
    };
    users.jarod = {
      description = "Jarod Hayes";
      group = "jarod";
      shell = pkgs-unstable.zsh;
      isNormalUser = true;
      uid = 1000;
      extraGroups = [
        "docker"
        "networkmanager"
        "wheel"
      ];
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICKVg3QSVZ8rNXHV2VNqmmDZ+Hk8sUWLNppNAtTsnIq8 jarod@jarodhayes.net-2025-08-31"
      ];
    };
  };
}
