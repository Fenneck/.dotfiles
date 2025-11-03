{ pkgs, ... }:

{

  services = {
    displayManager = {
      ly = {
        enable = true;
        x11Support = true; # <= I think this is causing the issue of why GTK theme wouldnt apply the theme.
        settings = {
          animation = "colormix";
        };
      };
    };
  };
}
