{ inputs,pkgs,... }:
{

    imports = [
      inputs.inir.homeModules.default
    ];

  programs.inir = {
    enable = true;
    users = [ "Fenneck" ];
    desktop.enable = false; # leave it off if your config already sets up Niri and a login screen
  };
}
