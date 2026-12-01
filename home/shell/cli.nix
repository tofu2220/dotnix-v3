{ pkgs, ... }:

{
  home.packages = with pkgs; [
    wl-clipboard
    rg
    fzf
    bat
    htop
    jq
    eza
  ];
}
