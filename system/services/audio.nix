{ pkgs, ... }:

{
  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
  };

  environment.systemPackages = with pkgs; [
    pavucontrol # PulseAudio volume control
    playerctl # Media player control
    pulseaudio # For pactl command
  ];
}
