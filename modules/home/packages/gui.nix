{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Multimedia
    audacity
    gimp
    media-downloader
    obs-studio
    pavucontrol
   # soundwireserver
    video-trimmer
    vlc

 
    ## Utility
    dconf-editor
    gnome-disk-utility
    zenity

  ];
}
