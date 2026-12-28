{pkgs,inputs,...} : {
 wayland.windowManager.hyprland = {
  enable = true;
  systemd.enable = false;
  systemd.variables = ["--all"];
  package = null;
  portalPackage = null;
  configType = "lua";
  settings = {};
  extraConfig = ''

  hl.bind("SUPER_L + T", hl.dsp.exec_cmd("kitty"));
  
  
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
