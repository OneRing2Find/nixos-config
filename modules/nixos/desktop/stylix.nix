# ============================================================================
# MODULE: Stylix System-Wide Theme
# DESCRIPTION: Unified color scheme, fonts, and cursor for GTK, Qt, Kitty, etc.
# ============================================================================
{ config, pkgs, ... }:

let
  # --- Available Base16 Color Schemes ---
  themes = {
    gruvbox     = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";
    gruvboxl    = "${pkgs.base16-schemes}/share/themes/gruvbox-light-medium.yaml";
    kanagawa    = "${pkgs.base16-schemes}/share/themes/kanagawa-dragon.yaml";
    oxocarbon   = "${pkgs.base16-schemes}/share/themes/oxocarbon-dark.yaml";
    bathory     = "${pkgs.base16-schemes}/share/themes/black-metal-bathory.yaml";
    everforest  = "${pkgs.base16-schemes}/share/themes/everforest-dark-hard.yaml";
    zenburn     = "${pkgs.base16-schemes}/share/themes/zenburn.yaml";
    irblack     = "${pkgs.base16-schemes}/share/themes/irblack.yaml";
  };
in
{
  stylix = {
    enable = true;
    autoEnable = true;

    # --- Base Theme & Wallpaper ---
    # Default color scheme on boot
    base16Scheme = themes.gruvbox;

    # Relative path to the wallpaper at ~/.config/nixos/wallpaper.png
    image = ../../../wallpaper.png;

    polarity = "dark";

    # --- System Fonts ---
    # Unified typography across terminals, browsers, and GTK/Qt applications
    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.inter;
        name = "Inter";
      };
      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };

      sizes = {
        terminal = 14;
        applications = 11;
        popups = 11;
        desktop = 10;
      };
    };

    # --- Cursor Theme ---
    # Unified cursor across X11, Wayland, GTK, and Qt
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };

    # --- Window Opacity ---
    # 1.0 = solid; lower values (e.g., 0.90) add transparency
    opacity = {
      terminal = 1.0;
      applications = 1.0;
      popups = 1.0;
      desktop = 1.0;
    };
  };

  # --- Theme Specialisations ---
  # Pre-built system profiles for instant theme switching without rebuilding
  specialisation = {
    kanagawa.configuration.stylix.base16Scheme   = pkgs.lib.mkForce themes.kanagawa;
    oxocarbon.configuration.stylix.base16Scheme  = pkgs.lib.mkForce themes.oxocarbon;
    bathory.configuration.stylix.base16Scheme    = pkgs.lib.mkForce themes.bathory;
    everforest.configuration.stylix.base16Scheme = pkgs.lib.mkForce themes.everforest;
    zenburn.configuration.stylix.base16Scheme    = pkgs.lib.mkForce themes.zenburn;
    irblack.configuration.stylix.base16Scheme    = pkgs.lib.mkForce themes.irblack;

    # Light themes also override polarity to "light"
    gruvboxl.configuration.stylix = {
      base16Scheme = pkgs.lib.mkForce themes.gruvboxl;
      polarity     = pkgs.lib.mkForce "light";
    };
  };
}
