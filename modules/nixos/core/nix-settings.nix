# ============================================================================
# MODULE: Nix Package Manager
# DESCRIPTION: Core Nix behavior, experimental features, and binary caches.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Package Policies ---
  nixpkgs.config.allowUnfree = true;

  # --- Nix Daemon Settings ---
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    
    # --- Binary Caches ---
    substituters = [ "https://hyprland.cachix.org" ];
    trusted-public-keys = [ "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" ];
    
    # --- Permissions ---
    trusted-users = [ "root" "archring" ];
  };
}
