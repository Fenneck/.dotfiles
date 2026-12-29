    
{ inputs,... }:
{

    imports = [
      inputs.dms.homeModules.dank-material-shell
    ];

    programs.noctalia = {
      enable = true;
      systemd.enable = true; #by default systemd is always false so be sure it set to true fucking dumbfuck

    };
  systemd = {
    enable = true;             # Systemd service for auto-start
    restartIfChanged = true;   # Auto-restart dms.service when dank-material-shell changes
  };

  # Core features
  enableSystemMonitoring = true;     # System monitoring widgets
  enableVPN = true;                  # VPN management widget
  enableDynamicTheming = true;       # Wallpaper-based theming (matugen)
  enableAudioWavelength = true;      # Audio visualizer (cava)
  enableCalendarEvents = true;       # Calendar integration (khal)
  }
