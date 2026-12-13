{ ... }:

{
  programs.yt-dlp.enable = true;
  programs.mpv = {
    enable = true;

    config = {
      hwdec = "auto-safe";
      mute = "yes";
      keepaspect-window = "no";
      force-window = "immediate";
      ytdl-format = "best[height<=720]/bestvideo[height<=720]+bestaudio";
      ytdl-raw-options = "write-auto-subs=,sub-langs=en.*";
      slang = "en,eng";
      sub-pos = 90;
    };
  };
}
