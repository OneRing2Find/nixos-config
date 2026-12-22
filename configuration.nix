# ============================================================================
# MODULE: Main NixOS System Configuration
# DESCRIPTION: Entry point importing hardware, core, nix, and desktop modules,
#              along with primary user accounts and essential base packages.
# ============================================================================
{ config, lib, pkgs, ... }:

{
  # --- System Modules ---
  imports = [
    ./hardware-configuration.nix

    # Hardware & Drivers
    ./modules/nixos/hardware/audio.nix
    ./modules/nixos/hardware/amdgpu.nix

    # Core System
    ./modules/nixos/core/boot.nix
    ./modules/nixos/core/locale.nix
    ./modules/nixos/core/networking.nix
    ./modules/nixos/core/services.nix
    ./modules/nixos/core/sshd.nix

    # Nix Package Manager & Caches
    ./modules/nixos/nix/caches.nix
    ./modules/nixos/nix/repositories.nix

    # Desktop & Sandboxes
    ./modules/nixos/desktop/hyprland.nix
    ./modules/nixos/desktop/gaming.nix
    ./modules/nixos/desktop/stylix.nix
  ];

  # --- System Version ---
  system.stateVersion = "26.05";

  # --- Users & Shell ---
  programs.zsh.enable = true;
  users.users.archring = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };

  # --- Essential Global Packages ---
  environment.systemPackages = with pkgs; [
    kitty
    neovim
  ];
}
