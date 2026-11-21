# ============================================================================
# MODULE: Hardware Video & Graphics (AMD)
# DESCRIPTION: OpenGL, Vulkan, and stability settings for AMD Radeon GPUs.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Graphics Drivers ---
  # Enable hardware-accelerated OpenGL/Vulkan and 32-bit support (needed for Steam/Wine)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # --- HDMI Signal & Power Stability ---
  # Prevent HDMI signal drops when idle on AMD Polaris GPUs (e.g., RX 550)
  boot.kernelParams = [
    "amdgpu.runpm=0"
    "pcie_aspm=off"
  ];
}
