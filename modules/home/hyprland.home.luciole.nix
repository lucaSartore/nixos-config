{ inputs, ... }:
{
  imports = [ inputs.luciole.homeModules.default ];

  gtk.gtk3.bookmarks = [
    "file:///mnt/truenas Nas"
  ];

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "list";
        show_hidden = true;
      };
    };
  };
}
