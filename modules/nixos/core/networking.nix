# ============================================================================
# MODULE: Networking
# DESCRIPTION: Hostname, NetworkManager configuration, and custom DNS.
# ============================================================================
{ config, pkgs, ... }:

{
  # --- Network Configuration ---
  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
    
    # --- DNS Servers ---
    nameservers = [ 
      "192.168.0.201" 
      "1.1.1.1" 
      "1.0.0.1"
      "2606:4700:4700::1111"
      "2606:4700:4700::1001"
    ];
  };
}
