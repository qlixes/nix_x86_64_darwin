{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.myProfiles.rustanalyser;

  rustAnalyzerVersion = "2026-12-21";
  rustAnalyzerDarwinSha256 = "sha256-+ral+/z9as/VNn3pIPJbLMSKK+b7IOs+ahWv3R2wS9E=";

  rustAnalyzerBin = pkgs.stdenv.mkDerivation {
    pname = "rust-analyzer";
    version = rustAnalyzerVersion;

    src = pkgs.fetchurl {
      url = "https://github.com/rust-lang/rust-analyzer/releases/download/${rustAnalyzerVersion}/rust-analyzer-x86_64-apple-darwin.gz";
      sha256 = rustAnalyzerDarwinSha256;
    };

    dontUnpack = true;

    nativeBuildInputs = [
      pkgs.gzip
    ];

    installPhase = ''
      runHook preInstall
      mkdir -p "$out/bin"
      gzip -dc "$src" > "$out/bin/rust-analyzer"
      chmod 0755 "$out/bin/rust-analyzer"
      runHook postInstall
    '';

    meta = with lib; {
      description = "Official prebuilt rust-analyzer binary for x86_64-apple-darwin";
      homepage = "https://github.com/rust-lang/rust-analyzer";
      platforms = [ "x86_64-darwin" ];
      license = with licenses; [
        asl20
        mit
      ];
      mainProgram = "rust-analyzer";
    };
  };
in
{
  options.myProfiles.rustanalyser.enable = lib.mkEnableOption "Rust Analyzer LSP server";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      rustAnalyzerBin
    ];
  };
}
