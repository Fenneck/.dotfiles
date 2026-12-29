# home-manager module
{ inputs, pkgs, ... }: {
  home.packages = [
    inputs.hyprmod.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
