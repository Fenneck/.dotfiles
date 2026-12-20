{ pkgs, ... }:
#OpenGl
{
  hardware = {
    graphics = {
      enable = true;
    };
  };
  hardware.enableRedistributableFirmware = true;
}
