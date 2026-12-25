# ============================================================================
# MODULE: NixVim - Plugins, LSP & Autocompletion
# DESCRIPTION: All Neovim plugins, Language Servers, Treesitter, and CMP.
# ============================================================================
{ ... }: {
  programs.nixvim.plugins = {
    
    # --- Navigation & UI Utilities ---
    gitsigns.enable = true;
    telescope.enable = true;
    nvim-tree.enable = true;
    trouble.enable = true;
    which-key.enable = true;
    treesitter.enable = true;

    # --- Language Server Protocol (LSP) ---
    lsp = {
      enable = true;
      servers = {
        # C/C++, Python, Nix, Configs, LaTeX
        clangd.enable = true;
        pyright.enable = true;
        # nil_ls.enable = true;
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
}
