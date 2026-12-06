{
  description = "Minimal dual‑host NixOS + home‑manager flake";

  inputs = {
    self.submodules = true;

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvim-config = {
      url = "path:./submodules/nvim";
      flake = false;
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations = {
        desktop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          # specialArgs = { inherit inputs; flake-overlays=flake-overlays; };
          specialArgs = {
            inherit inputs pkgs-unstable;
            configName = "desktop";
          };
          modules = [
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.lucas = ./hosts/desktop/home.nix;
              home-manager.extraSpecialArgs = {
                inherit inputs pkgs-unstable;
                configName = "desktop";
              };
            }
            ./modules/nixos/all.nix
            ./hosts/desktop
          ];
        };

        laptop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit inputs pkgs-unstable;
            configName = "laptop";
          };
          modules = [
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.lucas = ./hosts/laptop/home.nix;
              home-manager.extraSpecialArgs = {
                inherit inputs pkgs-unstable;
                configName = "laptop";
              };
            }
            ./modules/nixos/all.nix
            ./hosts/laptop
          ];
        };

        laptop-quindi = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit inputs pkgs-unstable;
            configName = "laptop-quindi";
          };
          modules = [
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.lucas = ./hosts/laptop-quindi/home.nix;
              home-manager.extraSpecialArgs = {
                inherit inputs pkgs-unstable;
                configName = "laptop-quindi";
              };
            }
            ./modules/nixos/all.nix
            ./hosts/laptop-quindi
          ];
        };

      };
    };
}
