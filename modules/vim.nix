{ config, lib, pkgs, ... }:
let
  cfg = config.myProfiles.vim;

  vimVersion = "9.2.1571";
  vimRev = "v${vimVersion}";
  # Ganti dengan hash SRI asli hasil nix-prefetch-url untuk vim/vim v9.2.1571
  vimSha256 = "sha256-RWlbN/w8mu5OzYzNFS2dfwFbgzXQ7eL5EFHnjkcYMe8=";

  vimSrc = pkgs.fetchFromGitHub {
    owner = "vim";
    repo = "vim";
    rev = vimRev;
    sha256 = vimSha256;
  };

  vimBuilt = pkgs.stdenv.mkDerivation {
    pname = "vim-custom";
    version = vimVersion;
    src = vimSrc;

    nativeBuildInputs = [
      pkgs.pkg-config
    ];

    buildInputs = [
      pkgs.ncurses
    ] ++ lib.optionals pkgs.stdenv.isDarwin [
      pkgs.libiconv
    ];

    hardeningDisable = lib.optionals pkgs.stdenv.isDarwin [
      "fortify"
    ];

    configureFlags = [
      "--with-features=huge"
      "--enable-multibyte"
      "--enable-terminal"
      "--disable-gui"
      "--disable-gtktest"
      "--without-x"
      "--with-tlib=ncurses"
    ];

    # Cegah autoconf Vim mengaktifkan Cocoa/AppKit dan mismatch deployment target di macOS
    preConfigure = lib.optionalString pkgs.stdenv.isDarwin ''
      export vim_cv_gui=no
      export enable_gui=no
      export ac_cv_prog_GUI=no
      export MACOSX_DEPLOYMENT_TARGET=13.0
    '';

    installTargets = [ "install" ];

    meta = with lib; {
      description = "Manually compiled Vim ${vimVersion}";
      platforms = [ "x86_64-darwin" "aarch64-darwin" "x86_64-linux" "aarch64-linux" ];
      license = licenses.vim;
    };
  };
in
{
  options.myProfiles.vim.enable = lib.mkEnableOption "Vim (manual compile)";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      vimBuilt
    ];

    environment.variables = {
      EDITOR = lib.mkForce "vim";
      VISUAL = lib.mkForce "vim";
    };
  };
}
