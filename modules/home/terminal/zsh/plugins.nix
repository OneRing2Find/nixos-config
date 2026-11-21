# ============================================================================
# MODULE: ZSH - Plugins & Enhancements
# DESCRIPTION: Completion, autosuggestions, and syntax highlighting.
# ============================================================================
{ ... }: {
  programs.zsh = {
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
  };
  programs.zoxide = {
   enable = true;
   enableZshIntegration = true;
   options = [ "--cmd cd" ];
  };
}
