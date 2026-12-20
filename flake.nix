{
 
  description = " This config could explod at any moment.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nur.url = "github:nix-community/NUR";
    alejandra.url = "github:kamadorueda/alejandra";
    
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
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

  outputs = inputs @ { nixpkgs, self, alejandra, ... }:
  let
      username = "fenneck";
      system = "x86_64-linux";
      host = "default";
      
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
          
            ./modules/core/program.nix 
            ./modules/home/ly.nix #Note ly.nix need to be in user level to being able to compile.
          
            inputs.home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
             # home-manager.backupFileExternsion = "hm-bak"; Issue with it 

             # Give HM flake inputs
             home-manager.extraSpecialArgs = {inherit inputs system username host ;};  

              home-manager.users.${username} =  {lib, ...}: {
                  home.username = username;
                  home.homeDirectory = lib.mkForce "/home/${username}";
                  home.stateVersion = "25.05";

                  imports = [
                    ./modules/home/default.nix
                  ];
                };
            }
          ];
        };
      };
    # Code formatter
    formatter.x86_64-linux = alejandra.defaultPackage.x86_64-linux;
    };
}

{
 
  description = " This config could explod at any moment.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nur.url = "github:nix-community/NUR";
    alejandra.url = "github:kamadorueda/alejandra";
    
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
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

  outputs = inputs @ { nixpkgs, self, alejandra, ... }:
  let
      username = "jerma";
      system = "x86_64-linux";
      host = "default";
      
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
          
            ./modules/core/program.nix 
            ./modules/home/ly.nix #Note ly.nix need to be in user level to being able to compile.
          
            inputs.home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
             # home-manager.backupFileExternsion = "hm-bak"; Issue with it 

             # Give HM flake inputs
             home-manager.extraSpecialArgs = {inherit inputs system username host ;};  

              home-manager.users.${username} =  {lib, ...}: {
                  home.username = username;
                  home.homeDirectory = lib.mkForce "/home/${username}";
                  home.stateVersion = "25.05";

                  imports = [
                    ./modules/home/default.nix
                  ];
                };
            }
          ];
        };
      };
    # Code formatter
    formatter.x86_64-linux = alejandra.defaultPackage.x86_64-linux;
    };
}
