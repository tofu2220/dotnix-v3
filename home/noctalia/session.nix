{
  programs.noctalia.settings = {
    wallpaper.enabled = true;
    backdrop.enabled = false;
    dock.enabled = false;
    desktop_widgets.enabled = false;
    calendar.enabled = false;
    weather.enabled = false;
    nightlight.enabled = false;

    lockscreen = {
      enabled = true;
      grace_period_seconds = 0;
    };

    idle = {
      pre_action_fade_seconds = 0;
      behavior = {
        lock = {
          enabled = true;
          timeout = 600;
          action = "lock";
        };

        # Turn off the screen one second after the lock action.
        screen-off = {
          enabled = true;
          timeout = 601;
          action = "screen_off";
        };
      };
    };
  };
}
