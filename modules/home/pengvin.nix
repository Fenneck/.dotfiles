{ pkgs, inputs, ... }:

 
let
  pengvin = inputs.pengvin.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
  dontCargoUseSystemLibs = true;
});
 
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