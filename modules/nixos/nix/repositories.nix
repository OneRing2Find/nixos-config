# ============================================================================
# MODULE: Nix Repositories & Daemon Policies
# DESCRIPTION: Nixpkgs policies (unfree), Flakes support, nix-ld, and GC.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Package Policies ---
  nixpkgs.config.allowUnfree = true;

  # --- Dynamic Linker (nix-ld) ---
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      # Add extra shared libraries here if external binaries need them
    ];
  };

  # --- Garbage Collection ---
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # --- Nix Daemon Features & Permissions ---
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "archring" ];
  };
}
