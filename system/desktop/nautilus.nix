{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    nautilus
    glycin-thumbnailer
    ffmpegthumbnailer
    papers
  ];

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "alacritty";
  };

  programs.dconf.enable = true;
  services.gvfs.enable = true;
}
