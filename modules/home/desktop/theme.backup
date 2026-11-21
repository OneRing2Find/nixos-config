# ============================================================================
# MODULE: Desktop Theme
# DESCRIPTION: Global dark mode, GTK, and Qt theme settings.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Dconf Settings (Global Dark Mode) ---
  # Applies to GTK3/GTK4 apps and Flatpaks
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  # --- GTK Configuration ---
  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark"; # Default GNOME dark theme
      package = pkgs.gnome-themes-extra;
    };
    cursorTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };

  # --- Qt Configuration ---
  # Synchronizes Qt apps (VLC, qBittorrent) with GTK Adwaita-dark
  qt = {
    enable = true;
    platformTheme.name = "adwaita"; 
    style.name = "adwaita-dark";
  };
}
