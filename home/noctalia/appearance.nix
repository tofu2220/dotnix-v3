{
  programs.noctalia.settings = {
    shell = {
      font_family = "JetBrainsMono Nerd Font";
      launch_apps_as_systemd_services = true;
      polkit_agent = true;
      clipboard_enabled = false;
      telemetry_enabled = false;
      niri_overview_type_to_launch_enabled = false;
      panel = {
        open_near_click_control_center = true;
        open_near_click_session = true;
        open_near_click_wallpaper = true;
      };
    };

    theme = {
      mode = "dark";
      shell_mode = "dark";
      source = "builtin";
      builtin = "Catppuccin";
      pure_black_dark = false;
      templates = {
        enable_builtin_templates = false;
        enable_community_templates = false;
      };
    };

    control_center = {
      # Keep the native Bluetooth tab available in Control Center.
      hidden_tabs = [ ];
    };

    osd = {
      position = "top_right";
      orientation = "horizontal";
      hide_delay_ms = 1500;
      scale = 0.90;
      background_opacity = 0.97;
      border = false;
      offset_x = 18;
      offset_y = 40;
    };
  };
}
