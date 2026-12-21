{ pkgs, ... }:
#OpenGl
{
  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    rustup
    gcc
    glslang
    pkg-config
    cmake
    gnumake
  ];


  hardware = {
    graphics = {
      enable = true;
    };
  };
  hardware.enableRedistributableFirmware = true;
}
