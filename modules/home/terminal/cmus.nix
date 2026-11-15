# ============================================================================
# MODULE: Cmus Music Player
# DESCRIPTION: Terminal music player settings, colorscheme, and auto-load.
# ============================================================================
{ pkgs, ... }:

{
  # --- Config Generation ---
  xdg.configFile."cmus/rc".text = ''
    # Auto-load music directory on startup
    add ~/Music

    # Solarized dark theme 
    colorscheme solarized-dark

    # General behavior
    set mouse=true
    set shuffle=true
  '';
}
