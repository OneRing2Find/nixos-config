# ============================================================================
# MODULE: ZSH - Theme & Starship Prompt
# DESCRIPTION: Starship visual prompt configuration synced with Stylix colors.
# ============================================================================
{ ... }: {
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$os$character";
      right_format = "$directory";

      os = {
        disabled = false;
        style = "bold blue";
        symbols = {
          NixOS = " ";
        };
      };

      character = {
        success_symbol = "[❯](bold purple) ";
        error_symbol = "[❯](bold red) ";
      };

      directory = {
        style = "bold bright-black";
        format = "[$path]($style)";
        truncation_length = 3;
        fish_style_pwd_dir_length = 1;
      };
    };
  };
}
