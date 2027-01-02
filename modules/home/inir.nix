{ inputs, pkgs,lib, ... }: {

    imports = [
    inputs.inir.homeModules.default
  ];  

  programs.inir = {
    enable = true;
    service.enable = true;
  };

#ai slop b.s, it just work, being fucking 3 hours I try to figure that shit
    systemd.user.services.inir = {
    Unit = {
      After = lib.mkForce [ "hyprland-session.target" ];
      PartOf = lib.mkForce [ "hyprland-session.target" ];
    };

    Install.WantedBy = lib.mkForce [
      "hyprland-session.target"
    ];
  };
}