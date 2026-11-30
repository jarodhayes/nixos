{ pkgs-unstable, ... }:

{
  programs.firefoxpwa = {
    enable = true;
    package = pkgs-unstable.firefoxpwa;
  };
}
