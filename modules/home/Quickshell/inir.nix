{ inputs, pkgs, ... }:
let
  # workaround: iNiR leaves libva out of its build inputs
  inirPackage = pkgs.callPackage "${inputs.inir}/nix/package.nix" {
    commit = inputs.inir.shortRev or "unknown";
    pkgs = pkgs // {
      libdrm = pkgs.symlinkJoin {
        name = "libdrm-with-libva";
        paths = [ (pkgs.lib.getLib pkgs.libdrm) (pkgs.lib.getLib pkgs.libva) ];
      };
    };
  };
in
{
  imports = [
    inputs.inir.homeModules.default
  ];

  programs.inir = {
    enable = true;
    package = inirPackage;
  };
}