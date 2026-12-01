{ inputs, pkgs, ... }:

{
  imports = [
    inputs.niri.homeModules.config
  ];
  programs.niri.package = pkgs.niri;

  programs.niri.settings = {
    binds = {

    };
  };
}
