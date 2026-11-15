# ============================================================================
# MODULE: Kitty Terminal
# DESCRIPTION: Terminal emulator settings, fonts, behavior, and keybindings.
# ============================================================================
{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    
    # --- Core Settings ---
    settings = {
      # Window Behavior
      confirm_os_window_close = 0;
      window_padding_width = 12;
      # background_opacity = "0.90";
      
      # Font Configuration
      font_family = "JetBrainsMono Nerd Font";
      font_size = "14.0";
      letter_spacing = "0.5";
      
      scrollback_pager = "nvim -c 'set local ft=terminal' -c 'normal G' -";
      
      wayland_enable_ime = true;
    };
  };
}
