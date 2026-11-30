{ pkgs-unstable, ... }:

{
  programs.vscode = {
    enable = true;
    package = pkgs-unstable.vscode;
    profiles.default.extensions = with pkgs-unstable.vscode-extensions; [
      jnoortheen.nix-ide
      mkhl.direnv
      nefrob.vscode-just-syntax
      yzhang.markdown-all-in-one
    ];
  };
}
