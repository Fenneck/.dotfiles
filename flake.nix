{
 
  description = " This config could explod at any moment.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nur.url = "github:nix-community/NUR";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    paper-mono = {
      url = "github:paper-design/paper-mono/main";
      flake = false;
    };

    superfile.url = "github:yorukot/superfile";
    # vicinae.url = "github:vicinaehq/vicinae";
    # zen-browser.url = "github:0xc000022070/zen-browser-flake/beta";
  };

  outputs =
    { nixpkgs, self, ... }@inputs:
    let
      username = "fenneck";
      system = "x86_64-linux";
      host = "Fenneck";
      
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
   in {
      nixosConfigurations = {
        "${host}" = nixpkgs.lib.nixosSystem rec {
           specialArgs = {
          inherit system;
          inherit inputs;
          inherit username;
          inherit host;
          };
          modules = [
            ./hosts/${host}/default.nix
            ./modules/core/bootloader.nix
            inputs.home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
             # home-manager.backupFileExternsion = "hm-bak"; Issue with it 

             # Give HM flake inputs
             # home-manager.extraSpecialsArgs = {inherit inputs system username host;}; Issue with it

              home-manager.users.${username} = {
                  home.username = username;
                  home.homeDirectory = "/home/${username}";
                  home.stateVersion = "24.11";

                  imports = [
                    ./hosts/${host}/default.nix
                    ./modules/home/default.nix
                  ];
                };
            }
          ];
        };
      };
    };
}
