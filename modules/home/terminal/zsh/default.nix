# ============================================================================
# MODULE: ZSH - Main Configuration
# DESCRIPTION: Entry point, submodule imports, environment variables, and history.
# ============================================================================
{ config, ... }: {
  
  # --- Submodules ---
  imports = [
    ./binds.nix
    ./scripts.nix
    ./theme.nix
    ./plugins.nix
    ./fastfetch.nix
  ];

  # --- Core ZSH ---
  programs.zsh = {
    enable = true;

    # --- History ---
    history = {
      size = 10000;
      save = 10000;
      path = "${config.home.homeDirectory}/.zsh_history";
      ignoreDups = true;
      ignoreAllDups = true;
      saveNoDups = true;
      share = true;
    };
  };
}
