# ============================================================================
# MODULE: Desktop Theme
# DESCRIPTION: Global dark mode, GTK, and Qt theme settings.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Dconf Settings (Global Dark Mode) ---
  # O Stylix já aplica isso, mas manter não dá conflito
  # dconf.settings = {
    # "org/gnome/desktop/interface" = {
      # color-scheme = "prefer-dark";
    # };
  # };

  # --- GTK Configuration ---
  gtk = {
    enable = true;
    # O Stylix vai controlar o theme e o cursorTheme automaticamente:
    # theme = { ... };
    # cursorTheme = { ... };

    # Ícones o Stylix NÃO gerencia, então você pode manter (ou trocar pelo Papirus-Dark):
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  # --- Qt Configuration ---
  # Comente tudo aqui, pois o Stylix configura o Qt5/Qt6 (kvantum/qtct) sozinho:
  # qt = {
  #   enable = true;
  #   platformTheme.name = "adwaita"; 
  #   style.name = "adwaita-dark";
  # };
}
