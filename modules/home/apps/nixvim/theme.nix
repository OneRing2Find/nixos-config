# ============================================================================
# MODULE: NixVim - Theme & UI
# DESCRIPTION: Catppuccin colorscheme, statusline, icons, and visual settings.
# ============================================================================
{ ... }: {
  programs.nixvim = {
    
    # --- Colorscheme ---
    colorschemes.catppuccin = {
      enable = true;
      settings = {
        flavour = "mocha";
        transparent_background = true;
        term_colors = true;
        integrations = {
          cmp = true;
          gitsigns = true;
          nvimtree = true;
          treesitter = true;
          telescope.enabled = true;
          lsp_trouble = true;
          which_key = true;
        };
      };
    };

    # --- UI Plugins ---
    plugins = {
      lualine.enable = true;
      web-devicons.enable = true;
    };

    # --- UI Customization ---
    opts = {
      termguicolors = true; # Enable 24-bit RGB colors
      cursorline = true;    # Highlight the current line
      scrolloff = 8;        # Keep 8 lines of context when scrolling
    };
  };
}
