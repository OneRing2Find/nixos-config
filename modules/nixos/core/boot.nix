# ============================================================================
# MODULE: Boot & Kernel
# DESCRIPTION: Bootloader configuration, EFI settings, and early kernel modules.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Bootloader Settings ---
  # Use systemd-boot and allow NixOS to update UEFI boot entries
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 3;

  # --- Early Kernel Modules ---
  # Load AMD GPU driver early in initrd for native resolution during boot
  boot.initrd.kernelModules = [ "amdgpu" ];

  # --- Kernel Version ---
  # Uncomment to pin a specific LTS kernel instead of the default latest stable
  # boot.kernelPackages = pkgs.linuxPackages_6_12;
}
