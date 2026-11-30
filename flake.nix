{
  description = "NixOS configuration for jarod, plus a portable home-manager config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";

      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config = {
          allowUnfree = true;
          permittedInsecurePackages = [
            "electron-39.8.10"
          ];
        };
      };
    in
    {
      # `sudo nixos-rebuild switch` picks this up automatically (attr name == hostname)
      nixosConfigurations.jarod = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit pkgs-unstable; };
        modules = [
          ./hosts/jarod
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit pkgs-unstable; };
              users.jarod = ./home;
            };
          }
        ];
      };

      # The personal home-manager config on its own, for use on any machine:
      #   home-manager switch --flake /etc/nixos#jarod
      homeModules.default = ./home;

      homeConfigurations.jarod = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        extraSpecialArgs = { inherit pkgs-unstable; };
        modules = [ ./home ];
      };
    };
}
