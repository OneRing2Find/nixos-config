{ config, pkgs, ... }:

{
  home.username = "archring";
  home.homeDirectory = "/home/archring";
  home.stateVersion = "26.05";

  imports = [
     ./modules/home/apps/nixvim/default.nix
     ./modules/home/apps/firefox.nix
     ./modules/home/apps/easyeffects/easyeffects.nix
     ./modules/home/terminal/zsh/default.nix
     ./modules/home/terminal/kitty.nix
     ./modules/home/terminal/tmux.nix
     ./modules/home/terminal/mpv.nix
     ./modules/home/packages.nix
     ./modules/home/desktop/theme.nix
     ./modules/home/desktop/xcompose.nix
     ./modules/home/terminal/cmus.nix
     ./modules/home/terminal/rclone.nix
     ./modules/home/terminal/git.nix
  ];

  programs.bash.enable = true;

  programs.home-manager.enable = true;
}
