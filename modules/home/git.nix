#Need to write something here not decided yet but I need this .nix so I won't forget :))))

{ ... }:
{
  programs.git = {
    enable = true;

    
    settings = {
      user = {
          Name = "Fenneck";
          Email = "missfenneck@hotmail.com";
      };
      merge.conflictStyle = "diff3";
      init.defaultBranch = "main";
    };
  };
}
