# ============================================================================
# MODULE: ZSH & Starship Prompt
# DESCRIPTION: Shell environment, history, aliases, and custom prompt.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Submodules ---
  imports = [
    ./fastfetch.nix
  ];

  # --- Environment Variables ---
  home.sessionVariables = {
    LANG = "en_US.UTF-8";
  };

  # ==========================================
  # ZSH Configuration
  # ==========================================
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # --- History ---
    history = {
      size = 10000;
      save = 10000;
      path = "${config.home.homeDirectory}/.zsh_history";
      ignoreDups = true;
      share = true;
    };

    # --- Aliases ---
    shellAliases = {
      # Modern replacements
      ls     = "eza --icons --group-directories-first";
      ll     = "eza -lh --icons --group-directories-first";
      la     = "eza -lah --icons --group-directories-first";
      tree   = "eza --tree --icons";
      htop   = "btm";
      top    = "btm";
      du     = "dust";
      dig    = "doggo";
      grep   = "rg";
      find   = "fd";
      
      # Archives
      unzip  = "ouch decompress";
      unrar  = "ouch decompress";
      untar  = "ouch decompress";
      zip    = "ouch compress";
      
      # System
      vi     = "nvim";
      vim    = "nvim";
      snvim  = "sudoedit";
#     update = "sudo nixos-rebuild switch --flake /etc/nixos/#nixos";
      update = "sudo nixos-rebuild switch --flake ~/.config/nixos";
      clean  = "nix-collect-garbage -d && sudo nix-collect-garbage -d && sudo nix-store --optimise";
      clear  = "printf '\\033[2J\\033[3J\\033[H'";
      
      # Coreutils defaults
      mkdir  = "mkdir -p";
      cp     = "cp -iv";
      mv     = "mv -iv";
      rm     = "rm -v";
      ip     = "ip -c";
      
      # Quick Navigation
      desk   = "cd ~/Desktop";
      doc    = "cd ~/Documents";
      dow    = "cd ~/Downloads";
      mus    = "cd ~/Music";
      pic    = "cd ~/Pictures";
      vid    = "cd ~/Videos";
      pub    = "cd ~/Public";
      tpl    = "cd ~/Templates";
      ni     = "cd /etc/nixos";
      conf   = "cd ~/.config/";
    };

    # --- Init Script (.zshrc) ---
    initContent = ''
      fastfetch

      eval "$(starship init zsh)"
      
      # Completion styling
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
      zstyle ':completion:*' menu select
      zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"

      # Zoxide integration (smart cd)
      if command -v zoxide &> /dev/null; then
        eval "$(zoxide init zsh)"
        alias cd="z"
      fi

      # Kitty specific fixes
      if [ "$TERM" = "xterm-kitty" ]; then
        alias ssh="kitty +kitten ssh"
      fi
    '';
  };

  # ==========================================
  # Starship Prompt Configuration
  # ==========================================
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$os$character";
      right_format = "$directory";

      os = {
        disabled = false;
        style = "bold #89b4fa";
        symbols = {
          NixOS = " ";
        };
      };

      character = {
        success_symbol = "[❯](bold #b4befe) ";
        error_symbol = "[❯](bold #f38ba8) ";
      };

      directory = {
        style = "bold #a6adc8";
        format = "[$path]($style)";
        truncation_length = 3;
        fish_style_pwd_dir_length = 1;
      };
    };
  };
}
