{ pkgs, ... }:

{
  programs.nix-ld.enable = true;
  programs.direnv.enable = true;
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      ll = "ls -l";
      update = "sudo nixos-rebuild switch";
    };
  };

  environment.systemPackages = [
    pkgs.curl
    pkgs.dig
    pkgs.glances
    pkgs.htop
    pkgs.kopia
    pkgs.openssl
    pkgs.pv
    pkgs.rclone # also needed by the ~/Drive mount (services/rclone-drive.nix)
    pkgs.unzip
    pkgs.vim
    pkgs.wget
  ];

  environment.sessionVariables = rec {
    XDG_CACHE_HOME = "$HOME/.cache";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_DATA_HOME = "$HOME/.local/share";
    XDG_STATE_HOME = "$HOME/.local/state";
    XDG_BIN_HOME = "$HOME/.local/bin";
    PATH = [
      "${XDG_BIN_HOME}"
    ];
  };
}
