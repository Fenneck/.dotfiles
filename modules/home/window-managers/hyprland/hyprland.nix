{pkgs,inputs,...} : {
 wayland.windowManager.hyprland = {
  enable = true;
  systemd.enable = true;
  
  systemd.variables = ["--all"];
  package = null;
  portalPackage = null;
  configType = "lua";
  settings = {
    exec-once = ["hyprctl setcursor graphite-light 24 &"];
        decoration = {
        dim_around = 0.5;
        dim_inactive = true;
        dim_strength = 0.3;
        inactive_opacity = 1.0;
        rounding = 12;
        shadow = {
            offset = "0 6";
            range = 30;
            render_power = 3;
            scale = 0.95;
        };
    };
    general = {
        border_size = 1;
        col = {
            active_border = "0xffffffff";
            inactive_border = "0xff9a9996";
        };
        extend_border_grab_area = 15;
        gaps_in = 5;
        gaps_out = 20;
        layout = "dwindle";
    };
  };
  extraConfig = ''

  hl.bind("SUPER_L + K", hl.dsp.exec_cmd("kitty"));
  hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))   
  
  hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
  hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
  hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
  hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))

  hl.bind("SUPER + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
  hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
  hl.bind("SUPER + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
  hl.bind("SUPER + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
  hl.bind("SUPER + Q", hl.dsp.window.close())

  '';

};
 

}
