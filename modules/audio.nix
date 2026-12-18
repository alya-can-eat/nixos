
{ config, pkgs, lib, ... }:


{
  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
  };

  security = {
    rtkit.enable = true; # Enable RealtimeKit for audio purposes
  };

  environment.systemPackages = [ pkgs.pipewire.jack ];   # provides pw-jack. services.pipewire.jack.enable is deprecated
}
