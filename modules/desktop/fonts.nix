{ pkgs-unstable, ... }:

{
  fonts = {
    fontDir.enable = true;
    fontconfig.enable = true;
    packages = with pkgs-unstable; [
      corefonts
      fira
      fira-code
      roboto
      ubuntu-classic
    ];
  };
}
