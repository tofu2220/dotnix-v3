
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Nix Language Server
    nil

    # Formatter
    nixfmt

    # Linter
    statix

    # Dead code analyzer
    deadnix
  ];
}
