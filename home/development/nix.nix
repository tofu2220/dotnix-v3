
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Nix Language Server
    nixd

    # Formatter
    nixfmt

    # Linter
    statix

    # Dead code analyzer
    deadnix
  ];
}
