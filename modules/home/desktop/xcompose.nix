# ============================================================================
# MODULE: XCompose
# DESCRIPTION: Custom keyboard combinations (e.g., ' + c = ç).
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Compose Key Configuration ---
  home.file.".XCompose".text = ''
    include "${pkgs.libX11}/share/X11/locale/en_US.UTF-8/Compose"

    <dead_acute> <c> : "ç"
    <dead_acute> <C> : "Ç"
    <apostrophe> <c> : "ç"
    <apostrophe> <C> : "Ç"
  '';

  # --- XDG Symlink ---
  xdg.configFile."XCompose".source = 
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.XCompose";
}
