{ config, lib, pkgs, ... }:
let
  cfg = config.myProfiles.libghosttyvt;

  zigPkg = config.myProfiles.zig.package;

  ghosttyVersion = "1.1.0";
  ghosttyTarballUrl = "https://release.files.ghostty.org/libghostty-vt/${ghosttyVersion}/libghostty-vt-${ghosttyVersion}.tar.gz";
  ghosttyHash = "sha256-5rx/Epm1fHTGH7+NigXMECl00KhIcx2uVou3o2Lu5XA=";

  # Opsional: arahkan ke derivation cache/vendor Zig jika build sandbox offline
  ghosttyDeps = null;

  ghosttySrc = pkgs.fetchurl {
    url = ghosttyTarballUrl;
    hash = ghosttyHash;
  };

  libghosttyVtBuilt = pkgs.stdenvNoCC.mkDerivation {
    pname = "libghosttyvt";
    version = ghosttyVersion;
    src = ghosttySrc;

    outputs = [ "out" "dev" ];
    strictDeps = true;
    dontSetZigDefaultFlags = true;
    dontFixup = true;
    doCheck = false;

    nativeBuildInputs = [
      zigPkg
      pkgs.pkg-config
      pkgs.cctools
    ];

    buildPhase = ''
      runHook preBuild

      export HOME="$TMPDIR/home"
      export XDG_CACHE_HOME="$TMPDIR/xdg-cache"
      export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-global-cache"
      export ZIG_LOCAL_CACHE_DIR="$TMPDIR/zig-local-cache"
      mkdir -p "$HOME" "$XDG_CACHE_HOME" "$ZIG_GLOBAL_CACHE_DIR" "$ZIG_LOCAL_CACHE_DIR"

      zig_flags=(
        "build"
        "-Dlib-version-string=${ghosttyVersion}"
        "-Dcpu=baseline"
        "-Doptimize=ReleaseFast"
        "-Dapp-runtime=none"
        "-Demit-lib-vt=true"
        "-Dsimd=true"
        "-Demit-xcframework=false"
        "--prefix" "$out"
      )

      ${lib.optionalString (ghosttyDeps != null) ''
        zig_flags+=("--system" "${ghosttyDeps}")
      ''}

      "${zigPkg}/bin/zig" "''${zig_flags[@]}"

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p "$dev/include" "$dev/lib" "$dev/share/pkgconfig"

      if [ -d "$out/include" ]; then
        cp -R "$out/include/." "$dev/include/"
      fi

      if [ -f "$out/lib/libghostty-vt.a" ]; then
        mv "$out/lib/libghostty-vt.a" "$dev/lib/"
      fi

      if [ -f "$out/lib/libghostty-vt.dylib" ]; then
        cp -R "$out/lib/libghostty-vt.dylib" "$dev/lib/"
      fi

      if [ -d "$out/share/pkgconfig" ]; then
        cp -R "$out/share/pkgconfig/." "$dev/share/pkgconfig/"
        for pc in "$dev/share/pkgconfig/"*.pc; do
          [ -f "$pc" ] && sed -i.bak "s|$out|$dev|g" "$pc" && rm -f "$pc.bak" || true
        done
      fi

      runHook postInstall
    '';

    meta = with lib; {
      description = "Ghostty VT library (${ghosttyVersion}) built with prebuilt Zig 0.17.1";
      homepage = "https://github.com/ghostty-org/ghostty";
      platforms = [ "x86_64-darwin" "aarch64-darwin" "x86_64-linux" "aarch64-linux" ];
      license = licenses.mit;
    };
  };
in
{
  options.myProfiles.libghosttyvt = {
    enable = lib.mkEnableOption "libghostty-vt (prebuilt Zig 0.17.1 build)";

    package = lib.mkOption {
      type = lib.types.package;
      default = libghosttyVtBuilt;
      readOnly = true;
      description = "Derivation hasil build libghostty-vt 1.1.0.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      libghosttyVtBuilt
      libghosttyVtBuilt.dev
    ];
  };
}
