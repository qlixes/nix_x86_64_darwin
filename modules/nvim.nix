{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.myProfiles.nvim;
  ghosttyVtCfg = config.myProfiles.libghosttyvt;
  zigCfg = config.myProfiles.zig;
  tsCfg = config.myProfiles.treesitter;

  nvimVersion = "0.14.0-dev";
  nvimRev = "177799fc012d7cdd5ec445ec84849224112217c2";
  nvimSha256 = "sha256-5oKyOZj8A2zzlgng4jXx4+9QyWnIyDVb5eGPF8bp5Z4=";

  ghosttyVtPkg = ghosttyVtCfg.package;
  ghosttyVtDev = ghosttyVtCfg.package.dev or ghosttyVtPkg;
  zigPkg = zigCfg.package;
  treesitterPkg = tsCfg.package;

  ccWrapper = pkgs.stdenv.cc;
  cctoolsPkg = pkgs.cctools or pkgs.darwin.cctools or null;

  luajitPkg = pkgs.luajit;
  luvPkg = pkgs.luajitPackages.luv;
  libluvPkg = pkgs.luajitPackages.libluv;

  toolchainInputs = lib.filter (p: p != null) [
    ccWrapper
    cctoolsPkg
    zigPkg
    pkgs.tree-sitter
  ];
  toolchainPath = lib.makeBinPath toolchainInputs;

  cmakePrefixPaths = lib.concatStringsSep ";" (
    map (p: "${p}") [
      ghosttyVtPkg
      ghosttyVtDev
      pkgs.libuv
      pkgs.utf8proc
      pkgs.unibilium
      pkgs.tree-sitter
      luajitPkg
      luvPkg
      libluvPkg
    ]
  );

  nvimCustom = pkgs.stdenv.mkDerivation {
    pname = "neovim-custom";
    version = nvimVersion;

    src = pkgs.fetchFromGitHub {
      owner = "neovim";
      repo = "neovim";
      rev = nvimRev;
      sha256 = nvimSha256;
    };

    nativeBuildInputs = [
      pkgs.cmake
      pkgs.ninja
      pkgs.pkg-config
      pkgs.makeWrapper
      zigPkg
    ];

    buildInputs = lib.filter (p: p != null) [
      ccWrapper
      cctoolsPkg
      pkgs.gettext
      pkgs.libuv
      pkgs.msgpack-c
      pkgs.tree-sitter
      pkgs.unibilium
      pkgs.utf8proc
      luajitPkg
      luvPkg
      libluvPkg
      ghosttyVtPkg
      ghosttyVtDev
    ];

    cmakeFlags = [
      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
      "-DUSE_BUNDLED=OFF"
      "-DENABLE_LTO=OFF"
      "-DCMAKE_PREFIX_PATH=${cmakePrefixPaths}"
      "-DGHOSTTY_INCLUDE_DIR=${ghosttyVtDev}/include"
      "-DLUV_INCLUDE_DIR=${libluvPkg}/include"
      "-DUTF8PROC_INCLUDE_DIR=${pkgs.utf8proc}/include"
    ];

    preConfigure = ''
      export MACOSX_DEPLOYMENT_TARGET=13.0
      export CMAKE_GENERATOR=Ninja
      export PKG_CONFIG_PATH="${ghosttyVtPkg}/lib/pkgconfig:${ghosttyVtDev}/share/pkgconfig:${ghosttyVtDev}/lib/pkgconfig:${pkgs.libuv}/lib/pkgconfig:${pkgs.utf8proc}/lib/pkgconfig:${pkgs.unibilium}/lib/pkgconfig''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
      export NIX_CFLAGS_COMPILE="-I${ghosttyVtDev}/include ''${NIX_CFLAGS_COMPILE:-}"
      export NIX_LDFLAGS="-L${ghosttyVtPkg}/lib -rpath ${ghosttyVtPkg}/lib -L${ghosttyVtDev}/lib ''${NIX_LDFLAGS:-}"
      export DYLD_FALLBACK_LIBRARY_PATH="${ghosttyVtPkg}/lib:${pkgs.libuv}/lib:${pkgs.utf8proc}/lib''${DYLD_FALLBACK_LIBRARY_PATH:+:$DYLD_FALLBACK_LIBRARY_PATH}"

      if [ -e "${ghosttyVtPkg}/lib/libghostty-vt.dylib" ]; then
        cmakeFlagsArray+=("-DGHOSTTY_LIBRARY=${ghosttyVtPkg}/lib/libghostty-vt.dylib")
      elif [ -e "${ghosttyVtPkg}/lib/libghostty-vt.1.1.0.dylib" ]; then
        cmakeFlagsArray+=("-DGHOSTTY_LIBRARY=${ghosttyVtPkg}/lib/libghostty-vt.1.1.0.dylib")
      elif [ -e "${ghosttyVtDev}/lib/libghostty-vt.a" ]; then
        cmakeFlagsArray+=("-DGHOSTTY_LIBRARY=${ghosttyVtDev}/lib/libghostty-vt.a")
      fi
    '';

    preBuild = ''
      export DYLD_FALLBACK_LIBRARY_PATH="${ghosttyVtPkg}/lib:${pkgs.libuv}/lib:${pkgs.utf8proc}/lib''${DYLD_FALLBACK_LIBRARY_PATH:+:$DYLD_FALLBACK_LIBRARY_PATH}"
    '';

    postInstall = ''
      mkdir -p "$out/lib/nvim/parser" "$out/share/nvim/runtime/queries"

      # Link parser (.so) dari myProfiles.treesitter
      if [ -d "${treesitterPkg}/lib/nvim/parser" ]; then
        for p in "${treesitterPkg}/lib/nvim/parser/"*.so; do
          [ -e "$p" ] || continue
          ln -sfn "$p" "$out/lib/nvim/parser/$(basename "$p")"
        done
      fi

      # Link queries (.scm) dari myProfiles.treesitter tanpa menimpa query bawaan Neovim
      if [ -d "${treesitterPkg}/queries" ]; then
        for qdir in "${treesitterPkg}/queries/"*; do
          [ -d "$qdir" ] || continue
          lang="$(basename "$qdir")"
          mkdir -p "$out/share/nvim/runtime/queries/$lang"
          for q in "$qdir/"*.scm; do
            [ -e "$q" ] || continue
            ln -sfn "$q" "$out/share/nvim/runtime/queries/$lang/$(basename "$q")"
          done
        done
      fi

      wrapProgram "$out/bin/nvim" \
        --prefix PATH : "${toolchainPath}" \
        --set VIMRUNTIME "$out/share/nvim/runtime" \
        --prefix DYLD_FALLBACK_LIBRARY_PATH : "${ghosttyVtPkg}/lib:${pkgs.libuv}/lib:${pkgs.utf8proc}/lib"
    '';

    meta = with lib; {
      description = "Neovim ${nvimVersion} built from source with myProfiles.libghosttyvt, myProfiles.zig, and myProfiles.treesitter";
      homepage = "https://github.com/neovim/neovim";
      platforms = [ "x86_64-darwin" ];
      license = licenses.asl20;
    };
  };
in
{
  options.myProfiles.nvim.enable = lib.mkEnableOption "Custom Neovim 0.14.0-dev";

  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = ghosttyVtCfg.enable;
        message = "myProfiles.nvim requires myProfiles.libghosttyvt.enable = true.";
      }
      {
        assertion = zigCfg.enable;
        message = "myProfiles.nvim requires myProfiles.zig.enable = true.";
      }
      {
        assertion = tsCfg.enable;
        message = "myProfiles.nvim requires myProfiles.treesitter.enable = true.";
      }
    ];

    environment.systemPackages = [
      nvimCustom
    ];
  };
}
