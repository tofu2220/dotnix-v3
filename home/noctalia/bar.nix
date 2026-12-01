{
  programs.noctalia.settings = {
    bar.default = {
      position = "top";
      enabled = true;
      auto_hide = false;
      reserve_space = true;
      layer = "top";

      thickness = 26;
      margin_ends = 0;
      padding = 6;
      widget_spacing = 8;

      background_opacity = 0.97;
      compositor_blur = false;
      shadow = false;
      concave_edge_corners = false;
      radius = 0;
      radius_top_left = 0;
      radius_top_right = 0;
      radius_bottom_left = 0;
      radius_bottom_right = 0;

      scale = 0.94;
      font_weight = 600;
      font_family = "Noto Sans";
      hover_highlight = false;

      start = [
        "cpu"
        "temperature"
        "ram"
        "media"
      ];

      center = [ "workspaces" ];

      end = [
        "control-center"
        "tray"
        "network"
        "bluetooth"
        "volume"
        "battery"
        "brightness"
        "notifications"
        "clock"
        "session"
      ];
    };

    widget = {
      cpu = {
        type = "sysmon";
        stat = "cpu_usage";
        visualization = "none";
        show_glyph = true;
        show_value = true;
      };

      temperature = {
        type = "sysmon";
        stat = "cpu_temp";
        visualization = "none";
        show_glyph = true;
        show_value = true;
      };

      ram = {
        type = "sysmon";
        stat = "ram_used";
        visualization = "none";
        show_glyph = true;
        show_value = true;
      };

      media = {
        type = "media";
        hide_artist = true;
        hide_album_art = false;
        hide_when_no_media = true;
        art_size = 16;
        min_length = 70;
        max_length = 165;
        title_scroll = "none";
      };

      workspaces = {
        type = "workspaces";
        style = "regular";
        show_labels = false;
        show_icons = false;
        hide_when_empty = false;

        change_color_on_hover = false;

        capsule_radius = 20.0;
        pill_scale = 0.55;
        active_pill_size = 2.8;
        inactive_pill_size = 1.0;
      };

      "control-center" = {
        type = "control-center";
        capsule = true;
        capsule_radius = 20.0;
        capsule_padding = 5.0;
      };

      network = {
        type = "network";
        show_label = false;
      };

      bluetooth = {
        type = "bluetooth";
        show_label = false;
      };

      tray = {
        type = "tray";
        drawer = true;
        match_adjacent_spacing = true;
      };

      battery = {
        type = "battery";
        display_mode = "glyph";
        show_label = true;
      };

      volume = {
        type = "volume";
        show_label = false;
      };

      brightness = {
        type = "brightness";
        show_label = false;
      };

      clock = {
        type = "clock";
        format = "{:%H:%M}";
      };
    };
  };
}
