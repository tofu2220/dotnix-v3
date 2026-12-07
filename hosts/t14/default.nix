{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../default.nix
  ];

  networking.hostName = "nixos-t14";

  systemd.services.alsa-init = {
    description = "Initialize ALSA sound cards for the microphone mute LED";
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.alsa-utils}/bin/alsactl init Generic_1";
    };
  };
}
