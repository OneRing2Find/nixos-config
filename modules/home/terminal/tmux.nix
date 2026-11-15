# ============================================================================
# MODULE: Tmux
# DESCRIPTION: Terminal multiplexer settings, keybindings, and plugins.
# ============================================================================
{ config, pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    
    # --- Core Settings ---
    shortcut = "b";
    mouse = true;
    keyMode = "vi";
    clock24 = true;
    escapeTime = 500;
    terminal = "screen-256color";
    baseIndex = 0;
    historyLimit = 2000;

    # --- Plugins ---
    plugins = with pkgs.tmuxPlugins; [
        sensible
        yank
        resurrect
    ];

    # --- Appearance / Status Bar ---
    extraConfig = ''
        set -g status-style bg='#1e1e2e',fg='#cdd6f4'
    '';
  };
}
