#!/bin/sh
# nix-store --gc && nix flake update && sudo -H nix run nix-darwin/master#darwin-rebuild -- switch --flake ~/nix-flake#macbook --no-write-lock-file --refresh
# nix-store --gc && nix flake update && sudo -H darwin-rebuild switch --flake ~/nix-flake#macbook --no-write-lock-file --refresh
# nix flake update && sudo -H darwin-rebuild switch --flake ~/nix-flake#macbook --no-write-lock-file --refresh && hash -r && nix-store --gc
nix flake update && darwin-rebuild build --flake .#macbook --refresh && sudo -H darwin-rebuild switch --flake .#macbook && hash -r && nix-store --gc

