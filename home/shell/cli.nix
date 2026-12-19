{ pkgs, ... }:

{
  home.packages = with pkgs; [
    wl-clipboard
    ripgrep
    fzf
    bat
    htop
    jq
    eza
    microfetch
    lm_sensors
    tree
  ];
}
