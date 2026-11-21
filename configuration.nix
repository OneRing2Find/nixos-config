{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/nixos/hardware/audio.nix
    ./modules/nixos/hardware/amdgpu.nix
    ./modules/nixos/core/boot.nix
    ./modules/nixos/core/locale.nix
    ./modules/nixos/core/networking.nix
    ./modules/nixos/core/nix-settings.nix
    ./modules/nixos/core/services.nix
    ./modules/nixos/desktop/hyprland.nix
    ./modules/nixos/desktop/stylix.nix
  ];

  system.stateVersion = "26.05";

  # --- Users ---
  programs.zsh.enable = true;
  users.users.archring = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };

  # --- global packages ---
  environment.systemPackages = with pkgs; [
    kitty
    neovim
  ];
}
