# ============================================================================
# MODULE: NixVim - Main Configuration
# DESCRIPTION: Core Neovim setup, submodule imports, and global options.
# ============================================================================
{ pkgs, ... }: {
  
  # --- Submodules ---
  imports = [
    ./rules.nix
    ./theme.nix
    ./binds.nix
    ./scripts.nix
    ./plugins.nix
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    
    # Resolves flake-input 'follows' warnings
    nixpkgs.source = pkgs.path;

    # --- Core Options ---
    globals.mapleader = " ";

    opts = {
      number = true;
      relativenumber = true;
      shiftwidth = 4;
      tabstop = 4;
      expandtab = true;
      undofile = true;
      undolevels = 10000;

      # Case-insensitive search (becomes case-sensitive if uppercase is used)
      ignorecase = true;
      smartcase = true;
    };
  };
}
