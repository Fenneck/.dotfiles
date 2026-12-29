{ ... }:
{
  imports = [
    ./ghostty
    ./window-managers
    ./nix-search
  #  ./waybar
    #./p10k
    ./packages
    #./rofi
   # ./scripts/scripts.nix
    ./superfile
    # ./swaync
    ./vscode
    ./zsh
    ./bat.nix
    ./browser.nix
   # ./btop.nix
    ./discord.nix
    ./fzf.nix
    ./git.nix
  #  ./gnome.nix
    ./gtk.nix
    ./kitty.nix
#    ./nemo.nix
  #  ./waypaper.nix
    ./xdg-mimes.nix
    ./yazi.nix
    ./fluxer.nix
  #  ./Noctulia.nix
    ./pengvin.nix
    ./radicle.nix
  # ./caelestia.nix
    ./dms.nix
  ];

    /*
    EXPAMPLE CAN BE MORE FLEXIBLE IN THE FUTURE          https://github.com/ryan4yin/nix-config/blob/2195a599d65847b2051edb7e1f690aa3d12a2030/home/linux/gui/base/desktop/default.nix#L47
    xdg.configFile =
        let
          mkSymlink = config.lib.file.mkOutOfStoreSymlink;
          confPath = "${config.home.homeDirectory}/nix-config/home/linux/gui/base/desktop/conf";
        in
        {
          "mako".source = mkSymlink "${confPath}/mako";
          "waybar".source = mkSymlink "${confPath}/waybar";
          "wlogout".source = mkSymlink "${confPath}/wlogout";
          "hypr/hypridle.conf".source = mkSymlink "${confPath}/hypridle.conf";
        };
    */

}
