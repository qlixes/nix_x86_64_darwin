{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.web;
in
{
  options.myProfiles.web.enable = lib.mkEnableOption "JavaScript, TypeScript & LuaJIT stack";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      bun
      nodejs_24
      typescript
      luajit
    ];
  };
}
