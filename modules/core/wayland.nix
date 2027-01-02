{ pkgs,lib,inputs, ... }:
{
/*    imports = [
    inputs.umbriel.nixosModules.default
  ];
 */
  programs = {
    hyprland = {
      enable = true;
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      # make sure to also set the portal package, so that they are in sync
      portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
      withUWSM = true; 
    
    };
    #niri.enable = true; 
    # umbriel.enable = true;
    
  };
 services.desktopManager.plasma6.enable = false;
 services.displayManager.defaultSession = lib.mkForce "hyprland";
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
