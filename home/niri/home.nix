{ inputs, ... }:

{
  imports = [
    inputs.niri.homeModules.config
  ];

  programs.niri.settings = {
    binds = {

    };
  };
}
