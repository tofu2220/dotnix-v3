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

  programs.niri.settings.hotkey-overlay.skip-at-startup = true;

  home.packages = with pkgs; [
    xwayland-satellite
    nwg-displays
  ];
}
