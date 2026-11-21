# ============================================================================
# MODULE: NixVim - Global Keymaps
# DESCRIPTION: Custom keyboard shortcuts across normal, visual, and insert modes.
# ============================================================================
{ ... }: {
  programs.nixvim.keymaps = [
    # --- Telescope ---
    { action = "<cmd>Telescope find_files<CR>"; key = "<leader>ff"; mode = "n"; options.desc = "Find files"; }
    { action = "<cmd>Telescope live_grep<CR>";  key = "<leader>fg"; mode = "n"; options.desc = "Live grep"; }

    # --- File Explorer & Diagnostics ---
    { action = "<cmd>NvimTreeToggle<CR>";       key = "<leader>e";  mode = "n"; options.desc = "Toggle file tree"; }
    { action = "<cmd>Trouble diagnostics toggle<CR>"; key = "<leader>xx"; mode = "n"; options.desc = "Toggle diagnostics"; }

    # --- General Convenience ---
    { action = "<cmd>w<CR>";                    key = "<C-s>";      mode = "n"; options.desc = "Save file"; }
    { action = "<cmd>nohlsearch<CR>";           key = "<Esc>";      mode = "n"; options.desc = "Clear search highlight"; }
  ];
}
