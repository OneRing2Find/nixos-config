# ============================================================================
# MODULE: Hardware Video & Graphics (AMD)
# DESCRIPTION: OpenGL, Vulkan, and 32-bit support for AMD Radeon GPUs.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Graphics Drivers ---
  hardware.graphics = {
    enable = true;
    
    # Required for 32-bit applications (like Steam and older games)
    enable32Bit = true;
  };
}
