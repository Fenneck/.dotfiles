{ pkgs,lib,inputs, ... }:
{
   imports = [
    inputs.umbriel.nixosModules.default
  ];

  programs = {
    hyprland.enable = false; 
    niri.enable = true; 
    umbriel.enable = true;
    
  };
 services.desktopManager.plasma6.enable = false;
 services.displayManager.defaultSession = lib.mkForce "niri";
 services.displayManager.sddm.enable = false;
 
 
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    config = {
      common.default = [ "gtk" ];
      hyprland.default = [
        "gtk"
        "hyprland"
      ];
    };

    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
}
