{ pkgs, ... }:

{
  imports = [
    ./autostart.nix
    ./binds.nix
    ./input.nix
    ./layout.nix
    ./nautilus.nix
    ./outputs.nix
  ];

  home.packages = with pkgs; [
    xwayland-satellite
    nwg-displays
  ];
}
