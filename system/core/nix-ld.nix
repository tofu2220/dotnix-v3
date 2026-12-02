{ pkgs, ... }:

{
  programs.nix-ld = {
    enable = true;

    libraries = with pkgs; [
      libGL
      libX11
      libXext
      libXcursor
      libXi
      libXrandr
    ];
  };
}
