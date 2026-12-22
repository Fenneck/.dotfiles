
{ pkgs, ... }:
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
    vulkan-tools
    vulkan-loader
    mesa

    wayland
    wayland-protocols
    libxkbcommon
    xorg.libX11
  ];



  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.enableRedistributableFirmware = true;
}
