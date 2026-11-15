# ============================================================================
# MODULE: NixVim - Language Specific Settings
# DESCRIPTION: Filetype plugins (ftplugin) configuring indentation per language.
# ============================================================================
{ ... }: {
  programs.nixvim = {
    extraFiles = {
      # --- LaTeX ---
      "ftplugin/tex.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        vim.opt_local.wrap = true
        vim.opt_local.spell = true
        print("LaTeX environment loaded")
      '';

      # --- Firmware & Configs (YAML/JSON) ---
      "ftplugin/yaml.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("YAML environment loaded")
      '';
      
      "ftplugin/json.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("JSON environment loaded")
      '';

      # --- Rust ---
      "ftplugin/rust.lua".text = ''
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = true
        print("Rust environment loaded")
      '';

      # --- Java ---
      "ftplugin/java.lua".text = ''
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = true
        print("Java environment loaded")
      '';

      # --- Python (PEP 8) ---
      "ftplugin/python.lua".text = ''
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = true
        print("Python environment loaded")
      '';

      # --- C/C++ ---
      "ftplugin/c.lua".text = ''
        vim.opt_local.commentstring = "// %s"
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = true
        print("C/C++ environment loaded")
      '';
      
      "ftplugin/cpp.lua".text = ''
        vim.opt_local.commentstring = "// %s"
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = true
        print("C++ environment loaded")
      '';

      # --- Nix ---
      "ftplugin/nix.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("Nix environment loaded")
      '';

      # --- Lua ---
      "ftplugin/lua.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("Lua environment loaded")
      '';

      # --- Web Ecosystem (JS / TS / HTML / CSS) ---
      "ftplugin/javascript.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("JavaScript environment loaded")
      '';

      "ftplugin/typescript.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("TypeScript environment loaded")
      '';

      "ftplugin/html.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("HTML environment loaded")
      '';

      "ftplugin/css.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("CSS environment loaded")
      '';

      # --- Go (Uses absolute tabs by design) ---
      "ftplugin/go.lua".text = ''
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = false
        print("Go environment loaded")
      '';

      # --- Shell Script (Bash/Zsh) ---
      "ftplugin/sh.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        print("Shell environment loaded")
      '';

      # --- Markdown ---
      "ftplugin/markdown.lua".text = ''
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.expandtab = true
        vim.opt_local.wrap = true
        vim.opt_local.spell = true
        vim.opt.spelllang = { 'pt_br', 'en' }
        print("Markdown environment loaded")
      '';
    };
  };
}
