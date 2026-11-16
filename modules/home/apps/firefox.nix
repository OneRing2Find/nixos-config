{ config, pkgs, ... }:

{
  programs.firefox = {
    enable = true;
    package = pkgs.firefox-esr;

    # --- Policies & Telemetry ---
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableFirefoxAccounts = false; # Set to true if you do not use Firefox Sync
      DontCheckDefaultBrowser = true;

      # --- Extensions ---
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          install_url = "https://mozilla.org";
          installation_mode = "force_installed";
        };
      };
    };

    # --- Preferences ---
    preferences = {
      # --- Disable Speech Synthesis / Accessibility Daemons ---
      "media.webspeech.synth.enabled" = false;
      "narrate.enabled" = false;

      # --- Clean Homepage & New Tab ---
      "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
      "browser.newtabpage.activity-stream.showSponsored" = false;
      "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;

      # --- Privacy & Tracking Protection ---
      "privacy.trackingprotection.enabled" = true;
      "dom.security.https_only_mode" = true;
      "datareporting.healthreport.uploadEnabled" = false;

      # --- Performance & Hardware Acceleration ---
      "gfx.webrender.all" = true;
      "media.ffmpeg.vaapi.enabled" = true;
    };
  };
}
