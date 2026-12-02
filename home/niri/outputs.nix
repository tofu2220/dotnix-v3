{ config, lib, pkgs, ... }:

{
  xdg.configFile.niri-config.source = lib.mkForce (
    pkgs.writeText "niri-config.kdl" ''
      ${config.programs.niri.finalConfig}
      include optional=true "${config.home.homeDirectory}/.config/niri/monitor.kdl"
    ''
  );
}
