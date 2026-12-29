{ inputs, ... }:
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;

    settings = {
      general.autostart = [ "noctalia" ];
      input.keyboard.layout = "us";
      
      keybinds = {
        "Mod+T" = "spawn kitty";
        "Mod+Q" = "window-close";
        "Mod" = "spawn noctalia msg panel-toggle launcher";
      };
    };
  };
}