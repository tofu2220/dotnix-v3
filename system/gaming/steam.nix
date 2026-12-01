# modules/gaming/steam.nix
{ ... }:

{
  programs.steam = {
    enable = true;
    extest.enable = true;
    protontricks.enable = true;
  };
}
