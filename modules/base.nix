{ pkgs, ... }:

{
  system.stateVersion = 4;

  nixpkgs.config = {
    allowUnfree = true;
    android_sdk.accept_license = true;
  };

  documentation.enable = false;
  documentation.doc.enable = false;
  documentation.man.enable = false;
  documentation.info.enable = false;

  nix.enable = false;

  # Mencegah crash/deadlock saat pcntl_fork() dieksekusi oleh Hyperf & gRPC di macOS Ventura
  environment.variables = {
    OBJC_DISABLE_INITIALIZE_FORK_SAFETY = "YES";
  };

  environment.systemPackages = with pkgs; [
    git
    jujutsu
    curl
    wget
    htop
    tree
    fzf
    fd
    ripgrep
    gh
    age
    (coreutils-prefixed.override { withPrefix = false; })
    fswatch
    bat
    btop
    karate
    k6
    openssl
    yt-dlp
    jq
  ];

  programs.zsh.enable = true;
}
