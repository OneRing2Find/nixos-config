# ============================================================================
# MODULE: Locale & Timezone
# DESCRIPTION: System timezone, language settings, and keyboard layouts.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Timezone ---
  time.timeZone = "America/Cuiaba";

  # --- Language & Formatting ---
  # System messages in English, regional formats (currency, date, numbers) in Brazilian Portuguese
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_CTYPE = "pt_BR.UTF-8";
    LC_NUMERIC = "pt_BR.UTF-8";
    LC_TIME = "pt_BR.UTF-8";
    LC_MONETARY = "pt_BR.UTF-8";
  };

  # --- Keyboard Layout ---
  # US International layout for TTY console and graphical sessions
  console.keyMap = "us";
  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
  };
}
