{
  programs.niri.settings.layout.default-column-width = {
    proportion = 0.5;
  };

  programs.niri.settings.window-rules = [
    {
      geometry-corner-radius = {
        top-left = 12.0;
        top-right = 12.0;
        bottom-left = 12.0;
        bottom-right = 12.0;
      };

      clip-to-geometry = true;
    }
  ];
}
