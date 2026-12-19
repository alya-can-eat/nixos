{ config, pkgs, lib, declarative-flatpak, ... }:


{
  imports = [
    declarative-flatpak.nixosModules.default
  ];

  services = {
    flatpak = {
      enable = true;
      runWithoutGui = true;
      alwaysRunOnActivation = true; # GL extension has to follow graphics driver version. Otherwise verry bad performance.
    };
  };


  systemd.user.timers = {
    manage-flatpaks-auto = {
      Install.WantedBy = [ "timers.target" ];
    };
  };
}
