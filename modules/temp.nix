
{ config, pkgs, lib, ... }:


{

  ### Refusing to evaluate package 'gtk+-2.24.33' in /nix/store/qqkr0nk9ljjsybbw0nw3kiigrhpdqpkc-source/pkgs/by-name/gt/gtk2/package.nix:155 because it has problems:
  ### - broken: gtk2 will be removed because because its final release 2.24.33 happened in December 2020.
  ### Packages using it should be migrated to gtk3 or gtk4 before NixOS 27.05.
  ### (https://github.com/NixOS/nixpkgs/issues/410814)
  nixpkgs.config = {
    problems.handlers = {
      "gtk+".broken = "warn";
    };
  };
}
