# ============================================================================
# MODULE: Hardware Audio (PipeWire)
# DESCRIPTION: Low-latency audio server replacing PulseAudio and JACK.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Realtime Privileges ---
  # Allow PipeWire to acquire realtime priority for low-latency audio processing
  security.rtkit.enable = true;

  # --- PipeWire Server ---
  services.pipewire = {
    enable = true;

    # ALSA support (including 32-bit apps/games)
    alsa.enable = true;
    alsa.support32Bit = true;

    # Compatibility layers for PulseAudio and JACK applications
    pulse.enable = true;
    jack.enable = true;

    # --- Power Management ---
    # Prevent WirePlumber from suspending audio outputs on idle (avoids audio pop/delay)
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
}
