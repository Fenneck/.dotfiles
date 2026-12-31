{ inputs, pkgs, ... }: {

    imports = [
    inputs.inir.homeModules.default
  ];  

  programs.inir = {
    enable = true;
    service.enable = true;
  };
}