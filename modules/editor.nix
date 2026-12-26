{ config, lib, pkgs, ... }:

let
  cfg = config.myProfiles.editor;
in
{
  options.myProfiles.editor.enable = lib.mkEnableOption "Linters, formatters, LSPs & Tree-sitter grammars";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      # Linters, Formatters & Parsers
      semgrep
      stylua
      isort
      pretty-php
      tree-sitter
      biome
      ast-grep
      lua-language-server
      pyright
      typescript-language-server
      eslint
      docker-language-server
      dockerfile-language-server
      docker-compose-language-service
      nixfmt
      statix
      ruff
      intelephense
      google-java-format
      jdt-language-server
      ktlint
      stylelint
      rustfmt
      taplo
      dockerfmt
      yamlfmt

      # Tree-sitter Grammars
      # tree-sitter-grammars.tree-sitter-php
      # tree-sitter-grammars.tree-sitter-lua
      # tree-sitter-grammars.tree-sitter-go
      # tree-sitter-grammars.tree-sitter-java
      # tree-sitter-grammars.tree-sitter-typescript
      # tree-sitter-grammars.tree-sitter-json
      # tree-sitter-grammars.tree-sitter-yaml
      # tree-sitter-grammars.tree-sitter-toml
      # tree-sitter-grammars.tree-sitter-markdown
      # tree-sitter-grammars.tree-sitter-markdown-inline
      # tree-sitter-grammars.tree-sitter-dockerfile
      # tree-sitter-grammars.tree-sitter-gitcommit
      # tree-sitter-grammars.tree-sitter-html
      # tree-sitter-grammars.tree-sitter-css
      # tree-sitter-grammars.tree-sitter-blade
      # tree-sitter-grammars.tree-sitter-rust
      # tree-sitter-grammars.tree-sitter-zig
      # tree-sitter-grammars.tree-sitter-javascript
      # tree-sitter-grammars.tree-sitter-nix
      # tree-sitter-grammars.tree-sitter-python
      # tree-sitter-grammars.tree-sitter-c
      # tree-sitter-grammars.tree-sitter-cpp
      # tree-sitter-grammars.tree-sitter-bash
      # tree-sitter-grammars.tree-sitter-kotlin
      # tree-sitter-grammars.tree-sitter-ruby
    ];
  };
}
