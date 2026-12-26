{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.go;

  goVersion = "1.27.3";
  goSrcSha256 = "sha256-bndJA1zzYPBrJXXRYup535/ajvZxiJ5cN1+OUHd/Jrs=";

  goFromSource = pkgs.stdenv.mkDerivation rec {
    pname = "go";
    version = goVersion;

    src = pkgs.fetchurl {
      url = "https://go.dev/dl/go${version}.src.tar.gz";
      sha256 = goSrcSha256;
    };

    nativeBuildInputs = [
      pkgs.go # dipakai sebagai GOROOT_BOOTSTRAP
      pkgs.bash
    ];

    buildInputs = [ ];

    # Paksa build lokal tanpa mengambil substituter/binary cache untuk derivation ini
    allowSubstitute = false;

    buildPhase = ''
      runHook preBuild

      export HOME="$TMPDIR"
      export GOCACHE="$TMPDIR/go-build"
      mkdir -p "$GOCACHE"

      export GOROOT_BOOTSTRAP="${pkgs.go}/share/go"
      export GOROOT_FINAL="$out/share/go"
      export GOOS="darwin"
      export GOARCH="amd64"

      cd src
      ./make.bash --no-clean

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      cd ..
      mkdir -p "$out/share/go" "$out/bin"
      cp -r bin pkg src VERSION "$out/share/go/"
      ln -s "$out/share/go/bin/go" "$out/bin/go"
      ln -s "$out/share/go/bin/gofmt" "$out/bin/gofmt"

      runHook postInstall
    '';

    meta = with lib; {
      description = "Go compiler & toolchain built from source";
      platforms = [ "x86_64-darwin" ];
      license = licenses.bsd3;
    };
  };
in
{
  options.myProfiles.go.enable = lib.mkEnableOption "Go toolchain built manually from source";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      goFromSource
    ] ++ (with pkgs; [
      golangci-lint
      golines
      sqls
      gotools
      air
      pprof
      sqruff
      gosec
      grpc
      protobuf
      gofumpt
      delve
      gdlv
      gopls
    ]);
  };
}
