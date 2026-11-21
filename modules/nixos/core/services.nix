# ============================================================================
# MODULE: Core Services
# DESCRIPTION: Essential background services, virtual filesystems, keyring, and compatibility tools.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Filesystems & Keyring ---
  # Virtual filesystem support for mounting network shares, MTP devices, and trash in file managers
  services.gvfs.enable = true;

  # Secret storage daemon for applications, tokens, and cloud clients (e.g., Nextcloud, Git)
  services.gnome.gnome-keyring.enable = true;

  # Enable FUSE to allow non-root users to mount filesystems and AppImages
  programs.fuse.enable = true;

  # --- Compatibility Utilities ---
  # Dynamically expose binaries in /bin and /usr/bin (e.g., /bin/bash, /usr/bin/python) for standard scripts
  services.envfs.enable = true;

  # --- Bloat & Accessibility Cleanup ---
  # Disable Speech Dispatcher daemon to avoid unnecessary background processes and audio warnings
  services.speechd.enable = false;

  # Disable AT-SPI accessibility bridges across GTK and Qt
  environment.sessionVariables = {
    NO_AT_BRIDGE = "1";
  };
}
