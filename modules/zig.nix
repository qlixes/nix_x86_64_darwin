{ config, lib, pkgs, ... }:
let
  cfg = config.myProfiles.zig;

  # Sesuaikan ke versi/tarball x86_64-macos yang tersedia di ziglang.org/download
  zigVersion = "0.17.1";
  zigUrl = "https://ziglang.org/download/${zigVersion}/zig-x86_64-macos-${zigVersion}.tar.xz";
  # Isi dengan SRI sha256 hasil: nix-prefetch-url --unpack <url> -> nix hash convert --hash-algo sha256 --to sri
  zigHash = "sha256-mvB7IDGfvQyS7katI+gdangrGq6iz7jcv/NfHSx927c=";

  zigPrebuilt = pkgs.stdenv.mkDerivation {
    pname = "zig-prebuilt";
    version = zigVersion;
    src = pkgs.fetchurl {
      url = zigUrl;
      hash = zigHash;
    };

    dontConfigure = true;
    dontBuild = true;
    dontFixup = true;

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/bin" "$out/lib/zig"
      cp -R . "$out/lib/zig/"
      ln -s "$out/lib/zig/zig" "$out/bin/zig"

      runHook postInstall
    '';

    meta = with lib; {
      description = "Prebuilt Zig ${zigVersion} for x86_64-darwin";
      homepage = "https://ziglang.org/";
      platforms = [ "x86_64-darwin" ];
      license = licenses.mit;
    };
  };
in
{
  options.myProfiles.zig = {
    enable = lib.mkEnableOption "Zig prebuilt toolchain";

    package = lib.mkOption {
      type = lib.types.package;
      default = zigPrebuilt;
      readOnly = true;
      description = "Derivation prebuilt Zig untuk di-wire ke modul lain (mis. libghosttyvt).";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      zigPrebuilt
    ];
  };
}
