{
  description = "Home Manager configuration of bgottlob";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nix-darwin = {
      url = "github:lnl7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    smart-splits-backend-kitty = {
      url = "github:smart-splits-nvim/backend-kitty";
      flake = false;
    };
  };

  outputs = inputs@{ nixpkgs, nix-darwin, home-manager, ... }:
  {
      homeConfigurations."bgottlob" = home-manager.lib.homeManagerConfiguration {
        extraSpecialArgs.backend-kitty-src = inputs.smart-splits-backend-kitty;
        modules = [ ./home.nix ];
      };

      nixosConfigurations = {
        kanto = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hosts/kanto/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs.backend-kitty-src = inputs.smart-splits-backend-kitty;
            }
          ];
        };

        johto = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hosts/johto/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs.backend-kitty-src = inputs.smart-splits-backend-kitty;
            }
          ];
        };
      };

      darwinConfigurations = {
        acro = nix-darwin.lib.darwinSystem {
          system = "aarch64-darwin";
          modules = [
            ./hosts/acro/darwin-configuration.nix
            home-manager.darwinModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs.backend-kitty-src = inputs.smart-splits-backend-kitty;
            }
          ];
        };
      };
    };
}
