# ============================================================================
# MODULE: ZSH - Init Scripts & Hooks
# DESCRIPTION: Custom .zshrc initialization, completion styling, and tool hooks.
# ============================================================================
{ ... }: {
  programs.zsh.initContent = ''
    fastfetch

    # Completion styling
    zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
    zstyle ':completion:*' menu select
    zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"

    # Kitty specific fixes
    if [ "$TERM" = "xterm-kitty" ]; then
      alias ssh="kitty +kitten ssh"
    fi
  '';
}
