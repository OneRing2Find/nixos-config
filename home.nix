# ============================================================================
# MODULE: Main Home Manager Configuration
# DESCRIPTION: Entry point importing desktop environment, GUI apps, terminal
#              tools, and user-level packages for archring.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- User Identity ---
  home.username = "archring";
  home.homeDirectory = "/home/archring";
  home.stateVersion = "26.05";

  # --- Home Modules ---
  imports = [
    # Desktop & Input
    ./modules/home/desktop/theme.nix
    ./modules/home/desktop/xcompose.nix

    # GUI Applications
    ./modules/home/apps/firefox.nix
    ./modules/home/apps/mpv.nix
    ./modules/home/apps/explorer.nix
    ./modules/home/apps/easyeffects/easyeffects.nix
    ./modules/home/apps/nixvim/default.nix

    # Terminal & CLI Tools
    ./modules/home/terminal/zsh/default.nix
    ./modules/home/terminal/kitty.nix
    ./modules/home/terminal/tmux.nix
    ./modules/home/terminal/git.nix
    ./modules/home/terminal/cmus.nix
    ./modules/home/terminal/rclone.nix

    # User Packages
    ./modules/home/packages.nix
  ];

  # --- Shell & Home Manager ---
  programs.bash.enable = true;
  programs.home-manager.enable = true;
}
