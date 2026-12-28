{ pkgs, ... }:
{
 
  
 
 
  systemd.user.targets.hyprland-session.Unit.Wants = [
    "xdg-desktop-autostart.target"
  ];
  wayland.windowManager.hyprland = {
    enable = true;
        package = null;
    portalPackage = null
    
    
  };
}
