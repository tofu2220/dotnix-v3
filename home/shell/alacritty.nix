# home/alacritty.nix
{ ... }:

{
  programs.alacritty = {
    enable = true;
    settings = {
      window.decorations = "None";
      font = {
        size = 11;
        normal.family = "JetBrainsMono Nerd Font";
      };
    };
  };
}
