# ============================================================================
# MODULE: Hyprland
# DESCRIPTION: System-level Wayland compositor configuration and portals.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Compositor ---
  programs.hyprland.enable = true;

  # --- XDG Desktop Portal ---
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };
}
