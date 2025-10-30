{ pkgs, ... }:
{
  home.packages = with pkgs; [ ly ];
  #services.displayManager.ly.enable = true;
}
