{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Compiler
    clang

    # Build tools
    meson
    ninja
    pkg-config

    # Language server & formatter
    clang-tools

    # Debugger
    lldb
  ];
}
