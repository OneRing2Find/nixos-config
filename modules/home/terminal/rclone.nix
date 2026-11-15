# ============================================================================
# MODULE: Rclone (Systemd User Services)
# DESCRIPTION: Auto-mounting for cloud drives and network shares via FUSE.
# ============================================================================
{ pkgs, ... }:

let
  # Common flags optimized for LAN / Cloud mounts
  commonMountFlags = [
    "--vfs-cache-mode full"
    "--vfs-cache-max-age 1h"
    "--dir-cache-time 5m"
  ];
in
{
  systemd.user.services = {

    # ==========================================
    # Mount: Google Drive
    # ==========================================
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

    # ==========================================
    # Mount: Nextcloud (Disabled)
    # ==========================================
    /* rclone-nextcloud = { ... }; */

    # ==========================================
    # Mount: Home Server (SFTP)
    # ==========================================
/*    rclone-sftp-server = {
      Unit = {
        Description = "Mount Home Server via SFTP";
        After = [ "network-online.target" ];
        Wants = [ "network-online.target" ];
      };
      Install = {
        WantedBy = [ "default.target" ];
      };
      Service = {
        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p %h/ValfendaSFTP";
        ExecStart = ''
          ${pkgs.rclone}/bin/rclone mount sftp-server:/valfenda %h/ValfendaSFTP \
            --vfs-cache-mode full \
            --buffer-size 64M \
            --vfs-cache-max-age 5s \
            --dir-cache-time 5s \
            --vfs-write-back 1s
        '';
        ExecStop = "${pkgs.fuse}/bin/fusermount -u %h/ValfendaSFTP";
        Restart = "on-failure";
        RestartSec = "10";
      };
    }; */

    # ==========================================
    # Mount: Home Server (SMB)
    # ==========================================
    rclone-smb-server = {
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
    };

    # ==========================================
    # Bisync: Home Server (SMB Local Sync)
    # ==========================================
    rclone-bisync-valfenda = {
      Unit = {
        Description = "Sincroniza pasta local com Valfenda SMB";
        After = [ "network-online.target" ];
        Wants = [ "network-online.target" ];
      };
      Service = {
        Type = "oneshot";
        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p %h/ValfendaSync";
        ExecStart = ''
          ${pkgs.rclone}/bin/rclone bisync %h/ValfendaSync smb-server:Valfenda \
            --exclude "minidlna/**" \
            --create-empty-src-dirs
        '';
      };
    };
  };

  # ==========================================
  # Timers (Agendamentos)
  # ==========================================
  systemd.user.timers = {
    rclone-bisync-valfenda = {
      Unit = {
        Description = "Timer de sincronizacao Valfenda SMB";
      };
      Timer = {
        OnBootSec = "2m";
        OnUnitActiveSec = "5m";
      };
      Install = {
        WantedBy = [ "timers.target" ];
      };
    };
  };
}
