{ inputs, config, ... }:
let
  wallpapers = "${config.home.homeDirectory}/.config/hypr/wallpapers";
in
{
  # changes made with the gui are at: ~/.local/state/noctalia/settings.toml
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      config_version = 20;

      bar = {
        order = [ "main" ];
        main = {
          start = [
            "control-center"
            "workspaces"
            "cpu"
            "ram"
            "network_rx"
            "network_tx"
          ];
          center = [ "date" ];
          end = [
            
            "weather"
            "media"
            "network"
            "bluetooth"
            "volume"
            "brightness"
            "battery"
            "tray"
            "clipboard"
            "notifications"
            "taskbar"
          ];
          margin_ends = 0;
          radius = 0;
          shadow = false;
          thickness = 25;
        };
      };

      desktop_widgets = {
        schema_version = 2;
        widget_order = [ ];
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        widget = { };
      };

      dock = {
        background_opacity = 1.0;
        icon_saturation = 1.0;
        radius_top_left = 16;
        radius_top_right = 16;
      };

      location.address = "Schio, Italy";

      theme = {
        community_palette = "One Dark Warmer";
        source = "community";
        templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "luciole" ];
        };
      };

      wallpaper = {
        directory = wallpapers;
        default.path = "${wallpapers}/od_tri.png";
      };

      widget = {
        control-center.glyph = "home";
        cpu = {
          show_cpu_cores = true;
          show_value = false;
        };
        date.format = "{:%a %d %b %H:%M:%S}";
        weather.show_condition = false;
        media = {
          album_art_only = true;
          hide_when_no_media = true;
        };
        network.peek = true;
        network_rx = {
          network_speed_compact = true;
          visualization = "none";
        };
        network_tx = {
          network_speed_compact = true;
          visualization = "none";
        };
        taskbar.only_active_workspace = true;
        workspaces.active_pill_size = 1.0;
      };
    };
  };
}
