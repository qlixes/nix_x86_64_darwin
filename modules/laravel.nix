{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.laravel;

  # Cukup ubah nilai di bawah ini jika ingin menaikkan versi rilis Laravel CLI
  version = "0.5.2";
  artifactName = "laravel-cli-x86_64-apple-darwin.tar.xz";
  sha256Hex = "a4a14db76308c5769a8830f3a22c5a89e86bf51b59428e126c9b661f3f1866ea";

  laravelCliSrc = pkgs.fetchurl {
    url = "https://github.com/laravel/cli-releases/releases/download/v${version}/${artifactName}";
    sha256 = sha256Hex;
  };

  laravelCliPkg = pkgs.stdenv.mkDerivation {
    pname = "laravel-cli";
    inherit version;

    src = laravelCliSrc;

    # Diperlukan untuk mengekstrak arsip .tar.xz
    nativeBuildInputs = [
      pkgs.xz
      pkgs.gnutar
    ];

    unpackPhase = ''
      runHook preUnpack
      tar -xJf "$src" --strip-components=1
      runHook postUnpack
    '';

    installPhase = ''
      runHook preInstall
      mkdir -p "$out/bin"

      if [ -f "./laravel" ]; then
        cp "./laravel" "$out/bin/laravel"
      elif [ -f "./bin/laravel" ]; then
        cp "./bin/laravel" "$out/bin/laravel"
      else
        echo "Binary 'laravel' tidak ditemukan di dalam arsip." >&2
        exit 1
      fi

      chmod +x "$out/bin/laravel"
      runHook postInstall
    '';

    meta = {
      description = "Laravel CLI binary (${version}) for x86_64-apple-darwin";
      platforms = [ "x86_64-darwin" ];
    };
  };
in
{
  options.myProfiles.laravel.enable = lib.mkEnableOption "Laravel CLI (PHP, Rust & Go skeletons)";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      laravelCliPkg
    ];
  };
}
