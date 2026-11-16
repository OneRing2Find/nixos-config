# ============================================================================
# MODULE: Core Services
# DESCRIPTION: Essential background services, VFS, and compatibility tools.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Filesystems & Keyring (Nextcloud, etc) ---
  services.gvfs.enable = true;
  services.gnome.gnome-keyring.enable = true;
  programs.fuse.enable = true;

  # --- Compatibility Utilities ---
  services.envfs.enable = true;
  programs.nix-ld.enable = true;

  # --- Disable sppechd accessebility ---
  services.speechd.enable = false;
}
