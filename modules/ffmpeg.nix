{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.ffmpeg;

  ffmpegVersion = "8.0";

  # Ganti dengan path /nix/store/... hasil `nix-store --add-fixed sha256 <file>`
  ffmpegZipStorePath = "/nix/store/1j9bviq2nn1xfwaslwah82fqvxx5yci2-ffmpeg-${ffmpegVersion}.zip";
  ffprobeZipStorePath = "/nix/store/4l426afg6wmiarzj3zp781yly3hxvs4n-ffprobe-${ffmpegVersion}.zip";

  ffmpegPrebuilt = pkgs.stdenvNoCC.mkDerivation {
    pname = "ffmpeg-evermeet";
    version = ffmpegVersion;

    nativeBuildInputs = [ pkgs.unzip ];
    dontUnpack = true;

    installPhase = ''
      runHook preInstall

      mkdir -p $out/bin
      unzip -o "${ffmpegZipStorePath}" -d $out/bin
      unzip -o "${ffprobeZipStorePath}" -d $out/bin
      chmod +x $out/bin/ffmpeg $out/bin/ffprobe

      runHook postInstall
    '';

    meta = with lib; {
      description = "Prebuilt static ffmpeg & ffprobe for x86_64-darwin";
      platforms = [ "x86_64-darwin" ];
      license = licenses.gpl3Plus;
    };
  };
in
{
  options.myProfiles.ffmpeg.enable = lib.mkEnableOption "FFmpeg toolchain";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      ffmpegPrebuilt
    ];
  };
}
