#Need to write something here not decided yet but I need this .nix so I won't forget :))))

{ ... }:
{
  programs.git = {
    enable = true;
    userName = "Fenneck";
    userEmail = "missfenneck@hotmail.com";
    
    settings = {
       merge.conflictStyle = "diff3";
        init.defaultBranch = "main";
    }
     extraConfig = {
      safe.directory = "/etc/nixos";
      safe.directory = "/home/yourusername/.dotfiles";
    };
  };
}
