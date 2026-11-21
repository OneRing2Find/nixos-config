# ============================================================================
# MODULE: Nix Package Manager
# DESCRIPTION: Core Nix behavior, garbage collection, dynamic linker, and binary caches.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Package Policies ---
  # Allow installation of proprietary / closed-source packages (e.g., drivers, Steam, Discord)
  nixpkgs.config.allowUnfree = true;

  # --- Dynamic Linker (nix-ld) ---
  # Run external/pre-compiled Linux binaries without manually packaging them for Nix
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      # Add extra libraries here
    ];
  };

  # --- Garbage Collection ---
  # Automatically remove old generations and unused /nix/store
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # --- Nix Daemon Settings ---
  nix.settings = {
    # Enable the modern Nix CLI and Flakes support
    experimental-features = [ "nix-command" "flakes" ];

    # --- Binary Caches ---
    # Fetch pre-built binaries from configured substituters instead of compiling from source
    substituters = [ "https://cachix.org" ];
    trusted-public-keys = [ "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" ];

    # --- Permissions ---
    # Users allowed to interact with the Nix daemon and use additional binary caches
    trusted-users = [ "root" "archring" ];
  };
}
