{ pkgs, username, ...}: 

{
  users = {
  users.${username} = {
  homeMode = "755";
    isNormalUser = true;
    description = "${username}";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
   defaultUserShell = pkgs.zsh;
  };
 nix = {
 settings = {
 auto-optimise-store = true;
 allowed-users = [ "${username}" ];
    experimental-features = [
        "nix-command"
        "flakes"
      ];
  };
 };
} 
