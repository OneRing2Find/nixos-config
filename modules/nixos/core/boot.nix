# ============================================================================
# MODULE: Boot & Kernel
# DESCRIPTION: Bootloader configuration, EFI settings, and early kernel modules.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Bootloader Settings ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  # --- Early Kernel Modules ---
  # Loads the video driver early in the boot process
  boot.initrd.kernelModules = [ "amdgpu" ]; 
}
