# home/alacritty.nix
{ ... }:

{
  programs.alacritty = {
    enable = true;
    settings = {
      window.opacity = 0.95;
      font = {
        size = 11;
        normal.family = "JetBrainsMono Nerd Font";
      };
    };
  };
}
