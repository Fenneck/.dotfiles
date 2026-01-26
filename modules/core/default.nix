{ ... }:
{
  imports = [
    ./program.nix
    ./bootloader.nix 
    ./hardware.nix
    ./xserver.nix
    ./network.nix
  # ./nh.nix
    ./pipewire.nix
    ./system.nix
  # ./user.nix
    ./wayland.nix
  ];
}

