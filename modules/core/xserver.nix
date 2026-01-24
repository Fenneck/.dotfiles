{
  username,
  pkgs,
  config,
  lib,
  ...
}:

{

  # services.greetd.enable = lib.mkDefault false;
  services = {

    xserver = {
      enable = true;
    };
    libinput = {
      enable = true;
    };
  };

  systemd.settings.Manager.DefaultTimeoutStopSec = "10s";
}
