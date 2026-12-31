{ pkgs,username, ...}: 

{
  users = {
  mutableUsers = true;
  users."${username}" = {
    isNormalUser = true;
    description = "${username}";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
   };
    defaultUserShell = pkgs.zsh;
  };
 
  environment.shells = with pkgs; [zsh];
  environment.systemPackages = with pkgs; [lsd fzf git];
  programs = {
    zsh = {
      ohMyZsh = {
        enable = true;
        theme = "agnoster";
        plugins = ["git"];
      };
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
     };
   };

}
