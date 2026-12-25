{ ... }:

{
  programs.swayimg = {
    enable = true;

    initLua = ''
      swayimg.imagelist.adjacent = true
      swayimg.imagelist.recursive = false
      swayimg.imagelist.order = "numeric"

      swayimg.format_conf = {
        ttf = { enable = false },
        video = { enable = false },
      }

      local viewer = swayimg.viewer
      viewer.default_scale = "optimal"
      viewer.loop = false

      viewer.on_key("Left", function()
        viewer.open("prev")
      end)

      viewer.on_key("Right", function()
        viewer.open("next")
      end)

      viewer.on_scroll(function(modifiers, _, vertical)
        if vertical == 0 or (modifiers ~= "" and modifiers ~= "Ctrl") then
          return
        end

        local pointer = swayimg.get_mouse_pos()
        viewer.set_abs_scale(viewer.scale * 1.1 ^ -vertical, pointer.x, pointer.y)
      end)
    '';
  };

  # Keep desktop defaults separate from Nautilus's user-managed mimeapps.list.
  xdg.configFile."niri-mimeapps.list".text = ''
    [Default Applications]
    image/avif=swayimg.desktop;
    image/gif=swayimg.desktop;
    image/jpeg=swayimg.desktop;
    image/png=swayimg.desktop;
    image/webp=swayimg.desktop;
  '';
}
