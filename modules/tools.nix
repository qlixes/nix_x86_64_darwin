{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.tools;
in
{
  options.myProfiles.tools.enable = lib.mkEnableOption "Zig, Ruby, build/analysis & AI CLI tools";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      # Zig
      # zig
      zls

      # Ruby
      ruby
      rufo
      ruby-lsp

      # Build, Analysis & Docs
      sonar-scanner-cli
      sonarlint-ls
      typst
      cmake

      # Automation & AI Tools
      claude-code
      claude-monitor
      context7-mcp
      ctx7
    ];
  };
}
