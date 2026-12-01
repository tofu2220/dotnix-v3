{ pkgs, ... }:

{
  imports = [
    ./autostart.nix
    ./home.nix
    ./nautilus.nix
    ./noctalia.nix
  ];

  home.packages = with pkgs; [
    xwayland-satellite
  ];
}
