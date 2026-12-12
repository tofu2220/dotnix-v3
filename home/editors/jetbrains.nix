{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # clion,rider: can no longer be updated due to dependencies on unmaintained components #590447
    intellij-idea
  ];
}
