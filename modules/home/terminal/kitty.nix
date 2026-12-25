{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    # Adiciona o tema Catppuccin Mocha oficial ao Kitty
    # themeFile = "Catppuccin-Mocha";

    settings = {
      confirm_os_window_close = 0;
      window_padding_width = 12;
      # background_opacity = "0.90"; # Opcional: ativa transparência para usar o blur do seu theme.lua

      font_family = "JetBrainsMono Nerd Font";
      font_size = "14.0";
      letter_spacing = "0.5";

      scrollback_pager = "nvim -c 'set local ft=terminal' -c 'normal G' -";
      wayland_enable_ime = true;

      allow_remote_control = "socket-only";
      listen_on = "unix:/tmp/kitty-{kitty_pid}";


      # --- Colors ---
      # foreground = "#dddddd";
      # background = "#000000";
      # selection_foreground = "#000000";
      # selection_background = "#fffacd";
      # cursor = "#cccccc";
      # cursor_text_color = "#111111";
    };
  };
}
