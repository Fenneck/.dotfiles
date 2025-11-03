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
    ../home/ly.nix

  ];
}

#This is a random commit so understand what the fuck going on here.
