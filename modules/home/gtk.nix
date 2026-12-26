{ pkgs, ... }:
{
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    nerd-fonts.caskaydia-cove
    nerd-fonts.symbols-only
    twemoji-color-font
    pkgs.noto-fonts-color-emoji
    fantasque-sans-mono
  ];

  gtk = {
    enable = true;
    font = {
      name = "CaskaydiaCove";
      size = 12;
    };
    theme = {
      name = "Tokyonight-Dark-Storm";
      package = pkgs.tokyonight-gtk-theme.override {
        colorVariants = [ "dark" ];
        tweakVariants = [
          "storm"
          "outline"
          "float"
        ];
        iconVariants = [ "Dark" ];
      };
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    cursorTheme = {
      name = "Graphite-Cursors";
      package = pkgs.graphite-cursors;
      size = 24;
    };
  };
  home.pointerCursor = {
    enable = true;
    name = "Graphite-Cursors";
    package = pkgs.graphite-cursors;
    size = 24;
  };

}
