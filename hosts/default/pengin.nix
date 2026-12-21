{ pkgs, inputs, ... }: {
  environment.systemPackages = [ inputs.pengvin.packages.${pkgs.system}.default ];
}   