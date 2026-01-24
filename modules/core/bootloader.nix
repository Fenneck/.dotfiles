{ pkgs, ... }:
{
  boot = {
    kernelPackages = pkgs.linuxPackages_zen 
     #kernelPackages = pkgs.linuxPackages_latest; # Kernel
     
     kernelParams = [
      "systemd.mask=systemd-vconsole-setup.service"
      "systemd.mask=dev-tpmrm0.device" # this is to mask that stupid 1.5 mins systemd bug lmao
      "nowatchdog"
      "modprobe.blacklist=sp5100_tco" # watchdog for AMD
      "modprobe.blacklist=iTCO_wdt" # watchdog for Intel
     ]
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      systemd-boot.configurationLimit = 15;
    };

    supportedFilesystems = [ "ntfs" ];
  };
}
