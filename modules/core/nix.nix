{ pkgs-unstable, ... }:

{
  nixpkgs.config.allowUnfree = true;

  nix = {
    package = pkgs-unstable.nix;
    settings = {
      warn-dirty = false;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };

    # Keep nix store from ballooning in size over time
    optimise.automatic = true;
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };
}
