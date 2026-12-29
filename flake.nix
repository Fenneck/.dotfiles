{

  description = " This config could explode at any moment.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nur.url = "github:nix-community/NUR";
    alejandra.url = "github:kamadorueda/alejandra";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    pengvin.url = "git+https://iris.radicle.network/rad:z2K8fticzSEZb5PF9YDFk2GHY3V3b";   
    hyprland.url = "github:hyprwm/Hyprland";

    radicle.url = "github:radicle-dev/heartwood";

  hyprmod = {
    url = "github:BlueManCZ/hyprmod";
    inputs.nixpkgs.follows = "nixpkgs";
  };


/*     dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    }; */


    
/*     umbriel.url = "github:noctalia-dev/umbriel/cachix"; */
/*  noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
     };
  noctalia-plugins = {
  url = "github:noctalia-dev/official-plugins";
  flake = false;
}; */

/* caelestia-shell = {
  url                    = "github:caelestia-dots/shell";
  inputs.nixpkgs.follows = "nixpkgs";
}; */

  
    inir = {
      url                    = "github:snowarch/inir";
      inputs.nixpkgs.follows = "nixpkgs";
    }; 
    

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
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
          {
            nixpkgs.overlays = [
              inputs.nix-cachyos-kernel.overlays.pinned
            ];
   
              nixpkgs.config.permittedInsecurePackages = [
              "radicle-node-1.10.3"
            ];     
        
          }

           
            ./hosts/${host}/default.nix
            ./modules/core/program.nix 
            ./modules/home/ly.nix #Note ly.nix need to be in user level to being able to compile.
          # ./modules/home/iNiR.nix
          
        #   inputs.inir.nixosModules.default
          

            inputs.home-manager.nixosModules.home-manager
            {

              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "hm-bak"; 
              home-manager.overwriteBackup = true;

              # Give HM flake inputs
              home-manager.extraSpecialArgs = {inherit inputs system username host ;};  

              home-manager.users.${username} =  {lib, ...}: {

                  home.username = username;
                  home.homeDirectory = lib.mkForce "/home/${username}";
                  home.stateVersion = "26.11";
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
