# ============================================================================
# MODULE: NixVim - Language Specific Settings
# DESCRIPTION: Filetype plugins (ftplugin) configuring indentation per language.
# ============================================================================
{ lib, ... }:

let
  # Helper to generate standard space-indented ftplugin files
  mkIndent = width: langs:
    lib.genAttrs (map (l: "ftplugin/${l}.lua") langs) (_: {
      text = ''
        vim.opt_local.shiftwidth = ${toString width}
        vim.opt_local.tabstop = ${toString width}
        vim.opt_local.expandtab = true
      '';
    });
in
{
  programs.nixvim.extraFiles =
    (mkIndent 2 [ "yaml" "toml" "json" "nix" "lua" "javascript" "typescript" "html" "css" ])
    // (mkIndent 4 [ "rust" "java" "python" ])
    // {
      # --- LaTeX (2 spaces + line wrap & spellcheck) ---
      "ftplugin/tex.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        vim.opt_local.wrap = true
        vim.opt_local.spell = true
      '';

      # --- C/C++ (4 spaces + // line comments) ---
      "ftplugin/c.lua".text = ''
        vim.opt_local.commentstring = "// %s"
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = true
      '';

      "ftplugin/cpp.lua".text = ''
        vim.opt_local.commentstring = "// %s"
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = true
      '';

      # --- Go ---
      "ftplugin/go.lua".text = ''
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = false
      '';
    };
}
