{ host, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./config.nix
    ./../../modules/core/default.nix

    ./pengin.nix
  ];
}
