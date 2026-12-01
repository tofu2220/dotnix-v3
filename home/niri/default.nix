{ pkgs, ... }:

{
  imports = [
    ./home.nix
    ./noctalia.nix
  ];

  home.packages = with pkgs; [
    xwayland-satellite
  ];
}
