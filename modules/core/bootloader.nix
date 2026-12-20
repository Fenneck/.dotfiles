{ config, lib, pkgs,... }:
{
  boot = {
    #kernelPackages = pkgs.linuxPackages_zen 
     #kernelPackages = pkgs.linuxPackages_latest; # Kernel
     kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
     kernelParams = [
      "systemd.mask=systemd-vconsole-setup.service"
      "systemd.mask=dev-tpmrm0.device" # this is to mask that stupid 1.5 mins systemd bug lmao
      "nowatchdog"
      "modprobe.blacklist=sp5100_tco" # watchdog for AMD
      "modprobe.blacklist=iTCO_wdt" # watchdog for Intel
     ];
         initrd.kernelModules = [];
    
      loader.systemd-boot.enable = true;
       loader.efi.efiSysMountPoint = "/boot";  #temnp for vmware maybe
      loader.efi.canTouchEfiVariables = true;
     
      loader.timeout = 5;
   


    supportedFilesystems = [ "ntfs" ];
   };
}
