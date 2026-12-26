{ pkgs, inputs, ... }:

# This is a prime example of an application that isn't in nixpkgs,
# but still needs a desktop launcher.
let
  pengvin = inputs.pengvin.packages.${pkgs.stdenv.hostPlatform.system}.default;

in
{

  home.packages = [
    pengvin
  ];

    xdg.desktopEntries.pengvin = {
    name = "pengvin";
    comment = "PengVIn GTAVI";
    exec = "${pengvin}/bin/pengvin gui";
    icon = "";
    terminal = false;
    categories = [ "Game" ];
  };
 
}