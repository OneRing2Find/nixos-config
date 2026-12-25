{ config, pkgs, ... }:

{
  programs.firefox = {
    enable = true;
    package = pkgs.firefox; # <-- Mudado de firefox-esr para firefox normal

    # --- Policies & Telemetry ---
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableFirefoxAccounts = false;
      DontCheckDefaultBrowser = true;

      # --- Desativar DNS over HTTPS (DoH) ---
      DNSOverHTTPS = {
        Enabled = false;
      };

      # --- Extensions ---
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          install_url = "https://mozilla.org"; # <-- Corrigido para baixar o .xpi direto
          installation_mode = "force_installed";
        };
      };
    };

    # --- Profile & Preferences (Home Manager syntax) ---
    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      extensions.force = true;

      settings = {
        # --- Habilita temas CSS e SVG do Stylix ---
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "svg.context-properties.content.enabled" = true;

        # --- Disable Speech Synthesis / Accessibility Daemons ---
        "media.webspeech.synth.enabled" = false;
        "narrate.enabled" = false;

        # --- accessibility disable ---
        "accessibility.force_disabled" = 1;

        # --- Clean Homepage & New Tab ---
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;

        # --- Privacy & Tracking Protection ---
        "privacy.trackingprotection.enabled" = true;
        "dom.security.https_only_mode" = true;
        "datareporting.healthreport.uploadEnabled" = false;

        # --- Desativar Recomendações, Sugestões de Recursos e Relay ---
        "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features" = false;
        "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons" = false;
        "extensions.relay.enabled" = false;

        # --- Performance & Hardware Acceleration ---
        "gfx.webrender.all" = true;
        "media.ffmpeg.vaapi.enabled" = true;
        # Descomente a linha abaixo apenas se o bug das letras voltar no Firefox normal:
        # "gfx.webrender.software" = true;
      };
    };
  };

  stylix.targets.firefox = {
    profileNames = [ "default" ];
    colorTheme.enable = true;
  };
}

