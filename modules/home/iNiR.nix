{config,lib,pkgs,...}: {


programs.inir = {
  enable = true;
  users = [ "fenneck" ];
  desktop.enable = false; # leave it off if your config already sets up Niri and a login screen
};
}
