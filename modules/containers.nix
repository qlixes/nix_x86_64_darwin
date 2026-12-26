{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.containers;
in
{
  options.myProfiles.containers.enable = lib.mkEnableOption "Container & security tools (Podman, Trivy)";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      trivy
      podman
      podman-compose
    ];
  };
}
