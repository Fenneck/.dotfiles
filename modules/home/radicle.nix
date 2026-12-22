{ config, lib, pkgs, ... }: {
  services.radicle.node = {
      enable = true;
  };
}