# ============================================================================
# MODULE: Hardware Audio (Pipewire)
# DESCRIPTION: Low-latency audio server replacing PulseAudio and JACK.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Realtime Privileges ---
  # Essential for Pipewire to acquire realtime priority for audio processing
  security.rtkit.enable = true;

  # --- Pipewire Server ---
  services.pipewire = {
    enable = true;
    
    # ALSA support
    alsa.enable = true;
    alsa.support32Bit = true;
    
    # Emulation layers for older applications
    pulse.enable = true;
    jack.enable = true;

    wireplumber.extraConfig."10-disable-powermanagement" = {
      "monitor.alsa.rules" = [
        {
          matches = [ { "node.name" = "~alsa_output.*"; } ];
          actions = {
            update-properties = {
              "session.suspend-on-idle" = false;
            };
          };
        }
      ];
    };
  };

     # --- EasyEffects Startup ---
  systemd.user.services.easyeffects = {
    description = "EasyEffects Daemon";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.easyeffects}/bin/easyeffects --gapplication-service";
      Restart = "on-failure";
    };
  };
}
