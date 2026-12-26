{
  description = "macOS system config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
    darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, darwin }:
  let
    system = "x86_64-darwin"; # A1708 = Intel

    unstablePkgs =
      let
        res = builtins.tryEval (import nixpkgs-unstable {
          inherit system;
          config = {
            allowUnfree = true;
            android_sdk.accept_license = true;
            allowUnsupportedSystem = true;
          };
        });
      in
        if res.success then res.value else null;

    pickUnstableOrFallback = pkgName: fallbackPkg:
      if unstablePkgs == null then
        fallbackPkg
      else
        let
          attrRes = builtins.tryEval (builtins.getAttr pkgName unstablePkgs);
          brokenRes =
            if attrRes.success then
              builtins.tryEval (attrRes.value.meta.broken or false)
            else
              { success = false; value = true; };
        in
          if attrRes.success && (!brokenRes.success || !(brokenRes.value or false)) then
            attrRes.value
          else
            fallbackPkg;

    toolchainOverlay = final: prev: {
      go = pickUnstableOrFallback "go" prev.go;
      rustc = pickUnstableOrFallback "rustc" prev.rustc;
      cargo = pickUnstableOrFallback "cargo" prev.cargo;
      rustfmt = pickUnstableOrFallback "rustfmt" prev.rustfmt;
    };

    pkgs = import nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
        android_sdk.accept_license = true;
      };
      overlays = [
        toolchainOverlay
      ];
    };
  in {
    darwinConfigurations.macbook = darwin.lib.darwinSystem {
      inherit system;
      modules = [
        ./modules/config.nix
        ./modules/base.nix
        ./modules/editor.nix
        ./modules/treesitter.nix
        ./modules/vim.nix
        ./modules/zig.nix
        ./modules/nvim.nix
        ./modules/libghosttyvt.nix
        ./modules/ffmpeg.nix
        ./modules/go.nix
        ./modules/python.nix
        ./modules/rustc.nix
        ./modules/rustup.nix
        ./modules/rustanalyser.nix
        ./modules/php.nix
        ./modules/web.nix
        ./modules/mobile.nix
        ./modules/kiri.nix
        ./modules/containers.nix
        ./modules/tools.nix
        ./modules/laravel.nix
        ({ pkgs, ... }: {
          myProfiles = {
            go.enable = true;
            python.enable = true;
            rustc.enable = true;
            rustup.enable = true;
            rustanalyser.enable = true;
            php = {
              enable = true;
              package = pkgs.php83;
              phpPackages = pkgs.php83Packages;
            };
            web.enable = true;
            mobile.enable = false;
            kiri.enable = true;
            containers.enable = true;
            tools.enable = true;
            editor.enable = true;
            treesitter.enable = true;
            vim.enable = true;
            zig.enable = true;
            libghosttyvt.enable = true;
            nvim.enable = true;
            laravel.enable = true;
            ffmpeg.enable = true;
          };
        })
      ];
    };
  };
}
