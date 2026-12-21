{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Compiler
    gcc

    # Build tools
    gnumake
    meson
    ninja
    pkg-config

    # Language server & formatter
    clang-tools

    # Debugger
    gdb
  ];
}
