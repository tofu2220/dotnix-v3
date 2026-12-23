{ pkgs, ... }:

{
  programs.niri.settings.hotkey-overlay.skip-at-startup = true;

  home.packages = with pkgs; [
    xwayland-satellite
    nwg-displays
  ];
}
