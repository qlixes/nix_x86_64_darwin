{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.mobile;
in
{
  options.myProfiles.mobile.enable = lib.mkEnableOption "Android, Java, Dart & Flutter stack";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      android-tools
      openjdk
      gradle
      dart
      scrcpy
      flutter
    ];
  };
}
