# ============================================================================
# MODULE: Rclone (Systemd User Services)
# DESCRIPTION: Auto-mounting for cloud drives and network shares via FUSE.
# ============================================================================
{ pkgs, ... }:

{
  systemd.user.services = {

    # --- Google Drive Mount ---
    rclone-gdrive = {
      Unit = {
        Description = "Mount Google Drive via Rclone";
        After = [ "network-online.target" ];
        Wants = [ "network-online.target" ];
      };
      Install = {
        WantedBy = [ "default.target" ];
      };
      Service = {
        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p %h/GoogleDrive";
        ExecStart = "${pkgs.rclone}/bin/rclone mount gdrive: %h/GoogleDrive --vfs-cache-mode full";
        ExecStop = "${pkgs.fuse}/bin/fusermount -u %h/GoogleDrive";
        Restart = "on-failure";
        RestartSec = "10";
      };
    };

    # --- Home Server Mount (SMB) ---
   /* rclone-smb-server = {
      Unit = {
        Description = "Mount Home Server via SMB";
        After = [ "network-online.target" ];
        Wants = [ "network-online.target" ];
      };
      Install = {
        WantedBy = [ "default.target" ];
      };
      Service = {
        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p %h/ValfendaSMB";
        ExecStart = ''
          ${pkgs.rclone}/bin/rclone mount smb-server:Valfenda %h/ValfendaSMB \
            --vfs-cache-mode writes \
            --dir-cache-time 30s \
            --vfs-cache-max-age 1m
        '';
        ExecStopPost = "${pkgs.fuse}/bin/fusermount -uz %h/ValfendaSMB";
        Restart = "on-failure";
        RestartSec = "10";
      };
    }; */
  };
}
