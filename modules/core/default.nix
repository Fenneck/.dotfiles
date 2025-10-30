{ ... }:
{
  imports = [
    ./bootloader.nix
    ./hardware.nix
    ./xserver.nix
    ./network.nix
    #./nh.nix
    ./pipewire.nix
    ./program.nix
    ./system.nix
    ./user.nix
    ./wayland.nix
  ];
}
