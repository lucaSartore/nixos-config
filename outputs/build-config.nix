raw-config: {
  # Required properties
  name = raw-config.name or (throw "`name` property must be set");
  main-nixos = raw-config.main-nixos or (throw "`main-nixos` property must be set");
  main-home-manager = raw-config.main-home-manager or (throw "`main-home-manager` property must be set");
  state-version = raw-config.state-version or (throw "`state-version` property must be set");

  # Properties with default
  system = raw-config.system or "x86_64-linux";
  has-bluetooth = raw-config.has-bluetooth or true;
  has-battery = raw-config.has-battery or false;
  has-small-screen = raw-config.has-small-screen or false;
}
