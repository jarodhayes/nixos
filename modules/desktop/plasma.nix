{ pkgs, ... }:

{
  services = {
    desktopManager.plasma6.enable = true;
    displayManager.sddm.enable = true;
    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
    };
  };

  environment.systemPackages = [
    pkgs.kdePackages.kcalc # Calculator
    pkgs.kdePackages.kcharselect # Character map
    pkgs.kdePackages.kclock # Clock app
    pkgs.kdePackages.kate # Text editor
    pkgs.kdePackages.kcolorchooser # Color picker
    pkgs.kdePackages.ksystemlog # System log viewer
    pkgs.kdePackages.sddm-kcm # SDDM configuration module
    pkgs.kdiff3 # File/directory comparison tool
  ];
}
