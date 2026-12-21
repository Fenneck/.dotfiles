{ pkgs, inputs, ... }:


#This is a prime example when a application have not a nix pkgs. But still want a way to get the launcher item
let
  pengvin = inputs.pengvin.packages.${pkgs.system}.default;

  pengvinLauncher = pkgs.makeDesktopItem {
    name = "pengvin";
    desktopName = "PengVIn";
    comment = "PengVIn game launcher";
    exec = "${pengvin}/bin/pengvin gui";
    # Note bc im fucking dumv : outPath: access the original source files. So we can take the logo.
    icon = "${inputs.pengvin.outPath}/assets/logo-light.svg";
    terminal = false;
    categories = [ "System" ];
  };

in {
  environment.systemPackages = [
    pengvin
    pengvinLauncher
  ];
}