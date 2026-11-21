# ============================================================================
# MODULE: Hyprland
# DESCRIPTION: System-level Wayland compositor configuration and portals.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Compositor ---
  # Enable Hyprland at the system level (sets up PAM, Wayland sessions, and security wrappers)
  programs.hyprland.enable = true;
}
