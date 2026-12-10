
{ config, pkgs, lib, ... }:


{
  boot = {
    ### full disk encryption; decrypt on boot ###
    initrd.luks.devices = {
      GLaDOS_luks = {
        # device = "/dev/disk/by-uuid/358b9e84-52cb-403c-b903-06ca33e3e520"; # adjust UUID after partitioning!
        device = "/dev/disk/by-label/GLaDOS_luks"; # Make sure label is correct!
        allowDiscards = true;
      };
    };

    ### swap for hibernation ###
    resumeDevice = "/dev/dm-1"; # use "swapon -s" for path
  };

  # don't time out on the password prompt
  fileSystems."/" = {
    options = [
      "x-systemd.device-timeout=infinity"
    ];
  };
}
