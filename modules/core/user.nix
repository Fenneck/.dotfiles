{
  pkgs,
  username,
  host,
  ...
}: 

{
  # This part should be rewrited because Fenneck is clearly not the way
  # the dotfile should be, if I decided to call my host BillClinton
  # All the dotfile fall a part
 
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;
    };
    # backupFileExtension = "hm-backup";
  

  users.users.${username} = {
    isNormalUser = true;
    description = "${username}";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.zsh;
  };
  nix.settings.allowed-users = [ "${username}" ];
} 
