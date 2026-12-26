{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.kiri;

  kiriVersion = "0.3.3";
  kiriSha256 = "sha256-B0ynvyQ/B/vpAbxNFpaYmMyk8qqLB5azDyfIh72+4jo=";

  defaultUser =
    if (config.system.primaryUser or null) != null && config.system.primaryUser != "" then
      config.system.primaryUser
    else
      "qlixes";

  effectiveUser =
    if (cfg.user or null) != null && cfg.user != "" then
      cfg.user
    else
      defaultUser;

  userEntry = config.users.users.${effectiveUser} or null;
  userName =
    if userEntry != null && (userEntry.name or null) != null && userEntry.name != "" then
      userEntry.name
    else
      effectiveUser;

  defaultDockerHost = "unix:///Users/${userName}/.kiri/docker.sock";

  helperInputs = lib.filter (p: p != null) [
    (pkgs.unzip or null)
    (pkgs.docker or null)
    (pkgs.docker-compose or null)
  ];
  helperPath = lib.makeBinPath helperInputs;

  kiriPrebuilt = pkgs.stdenv.mkDerivation {
    pname = "kiri-prebuilt";
    version = kiriVersion;

    src = pkgs.fetchurl {
      url = "https://github.com/libracoder/kiri/releases/download/v${kiriVersion}/Kiri-${kiriVersion}-x86_64.tar.gz";
      sha256 = kiriSha256;
    };

    nativeBuildInputs = [
      pkgs.makeWrapper
    ];

    dontUnpack = true;

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/bin" "$out/libexec"

      if tar -xzf "$src" -C "$out/libexec" 2>/dev/null; then
        :
      elif ${pkgs.unzip}/bin/unzip -q -o "$src" -d "$out/libexec" 2>/dev/null; then
        :
      else
        cp "$src" "$out/libexec/kiri"
        chmod +x "$out/libexec/kiri"
      fi

      kiri_bin=$(find "$out/libexec" -type f -name 'kiri' | head -n 1)
      if [ -n "$kiri_bin" ]; then
        chmod +x "$kiri_bin"
        ln -sf "$kiri_bin" "$out/bin/kiri"
      else
        echo "error: binary kiri not found in $out/libexec" >&2
        find "$out/libexec" -maxdepth 4 -ls >&2
        exit 1
      fi

      compose_bin=$(find "$out/libexec" -type f -name 'docker-compose' | head -n 1)
      if [ -n "$compose_bin" ]; then
        chmod +x "$compose_bin"
        ln -sf "$compose_bin" "$out/bin/docker-compose"
      fi

      for bin in kiri docker-compose; do
        if [ -x "$out/bin/$bin" ]; then
          wrapProgram "$out/bin/$bin" \
            --prefix PATH : "${helperPath}" \
            --set DOCKER_HOST "${cfg.dockerHost}"
        fi
      done

      runHook postInstall
    '';

    meta = with lib; {
      description = "Prebuilt Kiri container runtime for x86_64-darwin";
      platforms = [ "x86_64-darwin" ];
      license = licenses.unfree;
    };
  };
in
{
  options.myProfiles.kiri = {
    enable = lib.mkEnableOption "Kiri toolchain";

    user = lib.mkOption {
      type = lib.types.str;
      default = defaultUser;
      description = "Target macOS user for Kiri socket path.";
    };

    dockerHost = lib.mkOption {
      type = lib.types.str;
      default = defaultDockerHost;
      description = "DOCKER_HOST socket/endpoint exposed by Kiri.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      kiriPrebuilt
      pkgs.docker
      pkgs.docker-compose
    ];
  };
}
