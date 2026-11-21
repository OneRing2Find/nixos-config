# ============================================================================
# MODULE: NixVim - Autocommands & Custom Scripts
# DESCRIPTION: Event-driven behaviors and custom Lua user commands.
# ============================================================================
{ ... }: {
  programs.nixvim = {
    
    # --- Autocommands ---
    autoCmd = [
      {
        event = [ "TextYankPost" ];
        desc = "Highlight on yank";
        callback.__raw = ''
          function()
            vim.highlight.on_yank({ timeout = 200 })
          end
        '';
      }
    ];

    # --- Custom Lua Scripts & User Commands ---
    extraConfigLua = ''
    '';
  };
}
