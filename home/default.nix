{ ... }:

{
  imports = [
    ./editors
    ./emulators
    ./niri
    ./noctalia
    ./shell
    ./development
    ./fcitx5.nix
    ./firefox.nix
    ./fonts.nix
    ./alacritty.nix
    ./appearance.nix
    ./mpv.nix
    ./qbittorrent.nix
  ];

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  home.username = "tofu";
  home.homeDirectory = "/home/tofu";
  home.stateVersion = "26.11";
}
