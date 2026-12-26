{ pkgs, inputs, ... }:

# This is a prime example of an application that isn't in nixpkgs,
# but still needs a desktop launcher.
let
  pengvin = inputs.pengvin.packages.${pkgs.stdenv.hostPlatform.system}.default;

  pengvinLauncher = pkgs.makeDesktopItem {
    name = "pengvin";
    desktopName = "PengVIn";
    comment = "PengVIn GTAVI";
    exec = "${pengvin}/bin/pengvin gui";
    icon = "";
    terminal = false;
    categories = [ "Game" ];
  };

in
{
  home.packages = [
    pengvin
    pengvinLauncher
  ];
 
}