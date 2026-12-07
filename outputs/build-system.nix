{nixpkgs, nixpkgs-unstable, config, ...}@inputs:
let
    system-config = import ./build-config.nix config;
    pkgs-unstable = import nixpkgs-unstable {
      system = system-config.system;
      config.allowUnfree = true;
    };
in
nixpkgs.lib.nixosSystem { 
  system = system-config.system;
  specialArgs = {
    inherit inputs pkgs-unstable system-config;
  };
  modules = [
    inputs.home-manager.nixosModules.home-manager
    {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.lucas = system-config.main-home-manager;
      home-manager.extraSpecialArgs = {
        inherit inputs pkgs-unstable system-config;
      };
    }
    ../modules/nixos/all.nix
    system-config.main-nixos
  ];
}
