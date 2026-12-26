{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.rustup;
  rustupVersion = "1.28.1";
  rustupSrcHash = "sha256-hJp7vkVp6hfNGfqhU411lwVVeYntriUTCq7foqstzqQ=";
  rustupCargoHash = "sha256-ohHuhw/8ib/t4ZHnr5vHet+f/LD2PP2+Rk9KUOZhSF8=";

  rustupFromSource = pkgs.rustPlatform.buildRustPackage {
    pname = "rustup-from-source";
    version = rustupVersion;

    src = pkgs.fetchFromGitHub {
      owner = "rust-lang";
      repo = "rustup";
      rev = rustupVersion;
      hash = rustupSrcHash;
    };

    cargoHash = rustupCargoHash;
    cargoBuildFlags = [
      "--bin" "rustup-init"
      "--features" "no-self-update"
    ];
    cargoBuildSubdir = null;
    buildAndTestSubdir = null;

    # Matikan test block di terminalsource.rs agar --all-targets saat buildPhase tidak gagal
    postPatch = ''
      substituteInPlace src/process/terminalsource.rs \
        --replace-quiet "#[cfg(test)]" "#[cfg(all(test, feature = \"__disabled_nix_test\"))]"
    '';

    # Tidak menjalankan test (lib test) setelah build selesai
    doCheck = false;

    nativeBuildInputs = [
      pkgs.pkg-config
      pkgs.stdenv.cc
    ];

    buildInputs = [
      pkgs.curl
      pkgs.openssl
    ];

    postInstall = ''
      if [ -f "$out/bin/rustup-init" ] && [ ! -f "$out/bin/rustup" ]; then
        ln -s "$out/bin/rustup-init" "$out/bin/rustup"
      fi
    '';
  };
in
{
  options.myProfiles.rustup = {
    enable = lib.mkEnableOption "Build rustup from source";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      rustupFromSource
    ];
  };
}
