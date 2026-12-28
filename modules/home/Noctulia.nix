{ inputs,... }:
{

    imports = [
      inputs.noctalia.homeModules.default
    ];

    programs.noctalia = {
      enable = true;
      systemd.enable = true; #by default systemd is always false so be sure it set to true fucking dumbfuck

    };
  }
