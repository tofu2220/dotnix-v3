{ pkgs, ... }:

{
  imports = [
    ./autostart.nix
    ./binds.nix
    ./input.nix
    ./layout.nix
    ./nautilus.nix
    ./noctalia.nix
  ];

  home.packages = with pkgs; [
    xwayland-satellite
  ];
}
