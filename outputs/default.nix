inputs:
let
  build-system = import ./build-system.nix;

  desktop-config = {
    name = "desktop";
    main-nixos= ../hosts/desktop;
    main-home-manager = ../hosts/desktop/home.nix;
    has-bluetooth = false;
    state-version = "25.05"; # first version of NixOS installed on this particular machine (never change it)
  };

  laptop-config = {
    name = "laptop";
    main-nixos= ../hosts/laptop;
    main-home-manager = ../hosts/laptop/home.nix;
    has-battery = true;
    has-small-screen = true;
    state-version = "25.05"; # first version of NixOS installed on this particular machine (never change it)
  };

  laptop-quindi-config = {
    name = "laptop-quindi";
    main-nixos= ../hosts/laptop-quindi;
    main-home-manager = ../hosts/laptop-quindi/home.nix;
    has-battery = true;
    has-small-screen = true;
    state-version = "25.11"; # first version of NixOS installed on this particular machine (never change it)
  };
in
{
  nixosConfigurations = {
      desktop = build-system (inputs // { config = desktop-config; });
      laptop = build-system (inputs // { config = laptop-config; });
      laptop-quindi = build-system (inputs // { config = laptop-quindi-config; });
  };
}
