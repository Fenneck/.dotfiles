{
  #This repo was hugely inspiring by https://github.com/Frost-Phoenix.
  description = "This thing will going to explose  in any moment.";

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
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      lib = nixpkgs.lib;
    in
    {
      nixosConfigurations = {
        fenneck = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [ ./hosts/fenneck ];
          specialArgs = {
            host = "fenneck";
            inherit self inputs username;
          };
        };
      };
      laptop = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [ ./hosts/laptop ];
        specialArgs = {
          host = "laptop";
          inherit self inputs username;
        };
      };
    };
}
