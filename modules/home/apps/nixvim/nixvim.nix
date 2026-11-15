# ============================================================================
# MODULE: NixVim - Main Configuration
# DESCRIPTION: Core Neovim setup, options, keymaps, LSP, and plugins.
# ============================================================================
{ pkgs, ... }: {
  
  # --- Submodules ---
  imports = [
    ./languages_nvim.nix
    ./theme_nvim.nix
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
    };

    # --- Global Keymaps ---
    keymaps = [
      { action = "<cmd>Telescope find_files<CR>"; key = "<leader>ff"; mode = "n"; }
      { action = "<cmd>Telescope live_grep<CR>";  key = "<leader>fg"; mode = "n"; }
    ];

    # --- Plugins ---
    plugins = {
      lualine.enable = true;
      treesitter.enable = true;
      gitsigns.enable = true;
      telescope.enable = true;
      web-devicons.enable = true;

      # --- Language Server Protocol (LSP) ---
      lsp = {
        enable = true;
        servers = {
          # C/C++, Python, Nix, Configs, LaTeX
          clangd.enable = true;
          pyright.enable = true;
          nil_ls.enable = true;
          yamlls.enable = true;
          jsonls.enable = true;
          texlab.enable = true;
          
          # Rust
          rust_analyzer = {
            enable = true;
            installCargo = true;
            installRustc = true;
          };

          # Web Ecosystem
          ts_ls.enable = true;
          html.enable = true;
          cssls.enable = true;
          
          # Scripting & Others
          lua_ls.enable = true;
          gopls.enable = true;
          bashls.enable = true;
          marksman.enable = true;
          jdtls.enable = true;
        };
      };

      # --- Autocompletion (CMP) ---
      cmp = {
        enable = true;
        settings = {
          autoEnableSources = true;
          sources = [
            { name = "nvim_lsp"; }
            { name = "path"; }
            { name = "buffer"; }
          ];
          mapping = {
            "<CR>" = "cmp.mapping.confirm({ select = true })";
            "<Tab>" = "cmp.mapping(cmp.mapping.select_next_item(), {'i', 's'})";
            "<S-Tab>" = "cmp.mapping(cmp.mapping.select_prev_item(), {'i', 's'})";
          };
        };
      };
    };
  };
}
