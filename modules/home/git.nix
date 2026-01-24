#Need to write something here not decided yet but I need this .nix so I won't forget :))))

{ ... }:
{
  programs.git = {
    enable = true;
    userName = "Fenneck";
    userEmail = "missfenneck@hotmail.com";
     extraConfig = {
      init.defaultBranch = "main";
      safe.directory = "/etc/nixos";
      safe.directory = "/home/yourusername/.dotfiles";
    };
  };
}
