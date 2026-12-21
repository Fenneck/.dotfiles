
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

    radicle-node # for gtavi

    vulkan-tools
    vulkan-loader
    mesa

    wayland
    wayland-protocols
    libxkbcommon
    xorg.libX11
  ];

  nixpkgs.config.permittedInsecurePackages = ["radicle-node-1.10.3"];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.enableRedistributableFirmware = true;
}
