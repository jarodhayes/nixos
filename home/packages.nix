{ pkgs, pkgs-unstable, ... }:

let
  php = pkgs.php.buildEnv {
    extraConfig = "memory_limit = -1";
  };
in
{
  home.packages = [
    # Dev tools
    php
    pkgs.claude-code
    pkgs.graphviz
    pkgs.just
    pkgs.nixfmt
    pkgs.nodejs_26
    pkgs.opentofu
    pkgs.yazi
    pkgs.zellij
    pkgs-unstable.go
    pkgs-unstable.gum
    pkgs-unstable.headlamp
    pkgs-unstable.jetbrains-toolbox
    pkgs-unstable.k3s
    pkgs-unstable.k9s
    pkgs-unstable.rustup
    pkgs-unstable.tmux
    pkgs.sqlitebrowser
    pkgs.postman

    # Remote access
    pkgs-unstable.filezilla
    pkgs.realvnc-vnc-viewer
    pkgs-unstable.remmina
    pkgs-unstable.tigervnc

    # Desktop apps
    pkgs-unstable.backblaze-b2
    pkgs-unstable.bitwarden-desktop
    pkgs-unstable.chromium
    pkgs-unstable.keepassxc
    pkgs-unstable.kopia-ui
    pkgs-unstable.libreoffice-qt
    pkgs-unstable.nextcloud-client
    pkgs-unstable.obsidian
    # Stable until unstable's FHS env drops gtk2 (https://github.com/NixOS/nixpkgs/issues/410814)
    pkgs.onlyoffice-desktopeditors
    pkgs-unstable.signal-desktop
    pkgs-unstable.vlc

    # Spell checking
    pkgs-unstable.hunspell
    pkgs-unstable.hunspellDicts.en-us
    pkgs-unstable.hyphenDicts.en-us
  ];
}
