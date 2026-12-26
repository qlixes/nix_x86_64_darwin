{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.php;

  phpEnv = cfg.package.buildEnv {
    extensions = ({ all, enabled }: with all;
      (lib.filter (ext: ext != imap) enabled) ++ [
        amqp
        grpc
        protobuf
        apcu
        (swoole.overrideAttrs (oldAttrs: {
          nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [
            pkgs.pkg-config
          ];
          buildInputs = (oldAttrs.buildInputs or [ ]) ++ [
            pkgs.openssl
            pkgs.curl
            pkgs.brotli
          ];
          configureFlags = (oldAttrs.configureFlags or [ ]) ++ [
            "--enable-openssl"
            "--with-openssl-dir=${pkgs.openssl.dev}"
            "--enable-http2"
            "--enable-swoole-curl"
            "--enable-brotli"
          ];
        }))
        opentelemetry
        redis
        sodium
        pcov
      ]);

    extraConfig = ''
      swoole.use_shortname = 'Off'
      memory_limit = 1024M
      max_execution_time = 0
      opcache.enable = 1
      opcache.enable_cli = 1
      opcache.memory_consumption = 256
      opcache.interned_strings_buffer = 32
      opcache.max_accelerated_files = 20000
      opcache.validate_timestamps = 1
      opcache.revalidate_freq = 0
      pcov.enabled = 0
      apc.enable_cli = 1
      grpc.enable_fork_support = 1
    '';
  };
in
{
  options.myProfiles.php = {
    enable = lib.mkEnableOption "PHP & Swoole development stack";

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.php83;
      description = "Base PHP derivation (ubah ke pkgs.php84 bila migrasi penuh).";
    };

    phpPackages = lib.mkOption {
      type = lib.types.attrs;
      default = pkgs.php84Packages;
      description = "PHP package set untuk composer dan php-cs-fixer.";
    };

    extraPackages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = with pkgs; [
        mago
        tmux
        phpstan
        phpunit
        paratest
        frankenphp
      ];
      description = "CLI & QA tooling untuk PHP.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      phpEnv
      cfg.phpPackages.composer
      cfg.phpPackages.php-cs-fixer
    ] ++ cfg.extraPackages;
  };
}