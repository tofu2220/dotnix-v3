# system/gaming/steam.nix
{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    extest.enable = true;

    extraCompatPackages = [
      pkgs.proton-ge-bin
    ];

    extraPackages = [
      pkgs.gamescope
    ];
  };

  programs.gamemode.enable = true;
}
