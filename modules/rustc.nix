{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.myProfiles.rustc;

  rustVersion = "1.100.1";
  rustDarwinSha256 = "sha256-/0OZdpf9h0sEvfD8B+6uuEnajzEaCYAaXkCpcICxWFs=";

  ccWrapper = pkgs.stdenv.cc;
  cctoolsPkg = pkgs.cctools or pkgs.darwin.cctools or null;
  toolchainInputs = lib.filter (p: p != null) [
    ccWrapper
    cctoolsPkg
  ];
  toolchainPath = lib.makeBinPath toolchainInputs;

  rustPrebuilt = pkgs.stdenv.mkDerivation {
    pname = "rust-prebuilt";
    version = rustVersion;

    src = pkgs.fetchurl {
      url = "https://static.rust-lang.org/dist/rust-${rustVersion}-x86_64-apple-darwin.tar.gz";
      sha256 = rustDarwinSha256;
    };

    nativeBuildInputs = [
      pkgs.makeWrapper
    ];

    installPhase = ''
      runHook preInstall
      ./install.sh --prefix="$out" --components=rustc,cargo,rust-std-x86_64-apple-darwin

      for bin in rustc cargo; do
        if [ -f "$out/bin/$bin" ]; then
          wrapProgram "$out/bin/$bin" \
            --prefix PATH : "${toolchainPath}" \
            --set CC "${ccWrapper}/bin/cc" \
            --set CXX "${ccWrapper}/bin/c++" \
            --set CARGO_TARGET_X86_64_APPLE_DARWIN_LINKER "${ccWrapper}/bin/cc"
        fi
      done

      runHook postInstall
    '';

    meta = with lib; {
      description = "Official prebuilt Rust toolchain for x86_64-apple-darwin";
      platforms = [ "x86_64-darwin" ];
      license = with licenses; [
        asl20
        mit
      ];
    };
  };
in
{
  options.myProfiles.rustc.enable = lib.mkEnableOption "Rust toolchain";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      rustPrebuilt
      ccWrapper
      pkgs.cargo-tauri
      pkgs.rustfmt
    ];
  };
}
