{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.python;
in
{
  options.myProfiles.python.enable = lib.mkEnableOption "Python development stack";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      python3
      pyrefly
    ];
  };
}
