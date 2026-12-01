{ pkgs, ... }:

{
  imports = [
    ./autostart.nix
    ./keybinds.nix
    ./nautilus.nix
    ./noctalia.nix
  ];

  home.packages = with pkgs; [
    xwayland-satellite
  ];
}
