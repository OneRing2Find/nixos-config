# ============================================================================
# MODULE: Fastfetch
# DESCRIPTION: Terminal system information display tool (Neofetch alternative).
# ============================================================================
{ config, pkgs, ... }:

{
  programs.fastfetch = {
    enable = true;
    settings = {
      
      # --- Logo ---
      logo = {
        type = "kitty";
        source = "${config.home.homeDirectory}/Pictures/fastfetch/fastfetch.png";
        width = 28; 
        height = 12;
        padding = {
          top = 1;
          right = 4;
        };
      };

      # --- Display Format ---
      display = {
        separator = " ▐ ";
        color = {
          keys = "blue"; 
          separator = "bright_black";
          output = "white";
        };
      };

      # --- Information Modules ---
      modules = [
        {
          type = "custom";
          output = "";
        }
        {
          type = "title";
          color = {
            user = "cyan";
            at = "cyan";
            host = "cyan";
          };
        }
        {
          type = "separator";
          string = "─";
          color = "red";
        }    
        { type = "os";        key = ""; }
        { type = "kernel";    key = ""; }
        { type = "packages";  key = ""; }
        { type = "shell";     key = ""; }
        { type = "terminal";  key = ""; }
        { type = "wm";        key = ""; }
        { type = "uptime";    key = ""; }
        { type = "processes"; key = ""; }
        { 
          type = "font";
          key = "  "; # Aligns column by replacing the icon with spaces
          format = "JetBrainsMono Nerd Font (13.0)"; 
        }
        "break"
        {
          type = "colors";
          symbol = "circle";
        }
      ];
    };
  };
}
