{ pkgs, lib, ... }:

{
  imports = [
    ./appearance.nix
    ./bar.nix
    ./session.nix
  ];

  programs.noctalia = {
    enable = true;
    checkConfig = true;
    systemd.enable = true;
  };

  # Bind the Noctalia service lifecycle to the Niri session.
  systemd.user.services.noctalia = {
    Unit = {
      PartOf = lib.mkForce [ "niri.service" ];
      After = lib.mkForce [ "niri.service" ];
    };
    Install.WantedBy = lib.mkForce [ "niri.service" ];
  };

  home.packages = [
    pkgs.libnotify
  ];
}
