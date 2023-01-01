# ============================================================================
# MODULE: Gaming & Hardened Isolated Sandbox (Per-Game Boxes + Shared RO Runners)
# DESCRIPTION: Dedicated unprivileged gaming user, filtered controller passthrough,
#              Gamescope, automatic ACL cleanup, read-only shared runners pool,
#              locked --setup mode, --net confirmation prompt, and per-game boxes.
# ============================================================================
{ config, pkgs, ... }:

let
  # Internal script running INSIDE the unprivileged 'gamer' user (bwrap + gamescope)
  sandboxInner = pkgs.writeShellScript "sandbox-inner" ''
    NET_MODE="offline"
    BOX_NAME="default"

    while [ $# -gt 0 ]; do
      case "$1" in
        --net)
          NET_MODE="online"
          shift
          ;;
        --setup)
          NET_MODE="online"
          BOX_NAME="_setup"
          shift
          ;;
        --box)
          if [ -z "$2" ]; then
            echo "Error: --box requires a name (e.g., jogar --box fallout1)"
            exit 1
          fi
          BOX_NAME="$2"
          shift 2
          ;;
        *)
          break
          ;;
      esac
    done

    # Sanitize box name (only alphanumeric, dash, underscore)
    BOX_NAME=$(echo "$BOX_NAME" | tr -cd 'a-zA-Z0-9_-')
    [ -z "$BOX_NAME" ] && BOX_NAME="default"

    # Safety lock: --setup ONLY launches official Lutris and blocks extra commands
    if [ "$BOX_NAME" = "_setup" ]; then
      if [ $# -gt 0 ]; then
        echo "Security lock: --setup mode only launches Lutris (extra arguments blocked)."
        exit 1
      fi
      APP="lutris"
    else
      APP="''${1:-lutris}"
      if [ $# -gt 0 ]; then
        shift
      fi
    fi

    BASE_DIR="/home/gamer"
    RUNNERS_DIR="$BASE_DIR/Runners"
    RUNTIME_DIR="$BASE_DIR/Runtime"
    WINETRICKS_DIR="$BASE_DIR/WinetricksCache"

    if [ "$BOX_NAME" = "_setup" ]; then
      SANDBOX_DIR="$BASE_DIR/SetupBox"
    else
      SANDBOX_DIR="$BASE_DIR/Boxes/$BOX_NAME"
    fi

    mkdir -p "$SANDBOX_DIR/.local/share/lutris/runners" \
             "$SANDBOX_DIR/.local/share/lutris/runtime" \
             "$SANDBOX_DIR/.cache/winetricks" \
             "$RUNNERS_DIR" \
             "$RUNTIME_DIR" \
             "$WINETRICKS_DIR"

    # Dynamically bind only the filtered controller devices passed from the host
    DEV_ARGS=()
    for dev in $GAMEPAD_DEVS; do
      if [ -e "$dev" ]; then
        DEV_ARGS+=(--dev-bind "$dev" "$dev")
      fi
    done

    # Network isolation toggle (keeps UID mapping intact for ACLs/GPU while isolating PID, IPC, UTS, Cgroup)
    if [ "$NET_MODE" = "online" ]; then
      UNSHARE_ARGS=(--unshare-ipc --unshare-pid --unshare-uts --unshare-cgroup --ro-bind-try /run/systemd/resolve /run/systemd/resolve)
    else
      UNSHARE_ARGS=(--unshare-net --unshare-ipc --unshare-pid --unshare-uts --unshare-cgroup)
    fi

    # Runners, Runtime & Winetricks cache: writable ONLY in --setup mode, READ-ONLY in all game boxes
    if [ "$BOX_NAME" = "_setup" ]; then
      RUNNER_BINDS=(
        --bind "$RUNNERS_DIR" "/home/gamer/.local/share/lutris/runners"
        --bind "$RUNTIME_DIR" "/home/gamer/.local/share/lutris/runtime"
        --bind "$WINETRICKS_DIR" "/home/gamer/.cache/winetricks"
      )
    else
      RUNNER_BINDS=(
        --ro-bind "$RUNNERS_DIR" "/home/gamer/.local/share/lutris/runners"
        --ro-bind "$RUNTIME_DIR" "/home/gamer/.local/share/lutris/runtime"
        --ro-bind "$WINETRICKS_DIR" "/home/gamer/.cache/winetricks"
      )
    fi

    exec ${pkgs.bubblewrap}/bin/bwrap \
      --ro-bind /nix/store /nix/store \
      --ro-bind /etc /etc \
      --ro-bind-try /bin /bin \
      --ro-bind-try /usr /usr \
      --ro-bind-try /lib /lib \
      --ro-bind-try /lib64 /lib64 \
      --ro-bind /sys /sys \
      --dev /dev \
      --dev-bind /dev/dri /dev/dri \
      "''${DEV_ARGS[@]}" \
      --proc /proc \
      --tmpfs /tmp \
      --tmpfs /run \
      --ro-bind-try /run/udev /run/udev \
      --ro-bind /run/current-system /run/current-system \
      --ro-bind-try /run/opengl-driver /run/opengl-driver \
      --ro-bind-try /run/opengl-driver-32 /run/opengl-driver-32 \
      --tmpfs /dev/shm \
      --bind "$SANDBOX_DIR" "/home/gamer" \
      "''${RUNNER_BINDS[@]}" \
      --ro-bind-try "$WAYLAND_SOCKET" "/tmp/wayland-gamer" \
      --ro-bind-try "$PULSE_SOCKET" "/tmp/pulse-gamer" \
      "''${UNSHARE_ARGS[@]}" \
      --clearenv \
      --setenv PATH "/run/current-system/sw/bin" \
      --setenv HOME "/home/gamer" \
      --setenv USER "gamer" \
      --setenv XDG_RUNTIME_DIR "/tmp" \
      --setenv WAYLAND_DISPLAY "wayland-gamer" \
      --setenv PULSE_SERVER "unix:/tmp/pulse-gamer" \
      --die-with-parent \
      ${pkgs.gamescope}/bin/gamescope -W 2560 -H 1080 -w 2560 -h 1080 -- "$APP" "$@"
  '';

  # "jogar" command: confirms --net usage, grants temporary ACLs, passes gamepads, and cleans up on exit
  jogarScript = pkgs.writeShellScriptBin "jogar" ''
    # Interactive confirmation whenever --net is requested
    for arg in "$@"; do
      if [ "$arg" = "--net" ]; then
        echo "⚠️  ATENÇÃO: Você está prestes a iniciar a sandbox COM ACESSO À INTERNET (--net)."
        echo "   O aplicativo dentro da caixa poderá acessar sua rede local e a internet."
        printf "   Tem certeza que deseja continuar? [s/N]: "
        read -r CONFIRM
        case "$CONFIRM" in
          [sSyY]|[sS][iI][mM]|[yY][eE][sS])
            break
            ;;
          *)
            echo "Operação cancelada."
            exit 1
            ;;
        esac
      fi
    done

    MY_UID=$(id -u)
    WAYLAND_SOCK="/run/user/$MY_UID/''${WAYLAND_DISPLAY:-wayland-1}"
    PULSE_SOCK="/run/user/$MY_UID/pulse/native"

    # Detect ONLY devices classified by kernel/udev as joystick/gamepad (blocks keyboard/mouse sniffing)
    GAMEPADS=""
    for dev in /dev/input/event* /dev/input/js*; do
      [ -e "$dev" ] || continue
      if ${pkgs.systemd}/bin/udevadm info --query=property --name="$dev" 2>/dev/null | grep -q "ID_INPUT_JOYSTICK=1"; then
        GAMEPADS="$GAMEPADS $dev"
      fi
    done

    # Also expose matching hidraw nodes by checking if the parent device owns a joystick input
    if [ -n "$GAMEPADS" ]; then
      UDEV_DB=$(${pkgs.systemd}/bin/udevadm info --export-db 2>/dev/null)
      for hid in /dev/hidraw*; do
        [ -e "$hid" ] || continue
        PARENT_PATH=$(${pkgs.systemd}/bin/udevadm info -q path -n "$hid" 2>/dev/null | sed 's|/hidraw/hidraw[0-9]*||')
        if [ -n "$PARENT_PATH" ]; then
          if printf '%s\n' "$UDEV_DB" | grep -A 15 "P: $PARENT_PATH/" | grep -q "ID_INPUT_JOYSTICK=1"; then
            GAMEPADS="$GAMEPADS $hid"
          fi
        fi
      done
    fi

    # Revoke all temporary ACL permissions immediately when the session ends
    cleanup() {
      ${pkgs.acl}/bin/setfacl -x u:gamer "$WAYLAND_SOCK" 2>/dev/null || true
      ${pkgs.acl}/bin/setfacl -x u:gamer "$PULSE_SOCK" 2>/dev/null || true
      ${pkgs.acl}/bin/setfacl -x u:gamer "/run/user/$MY_UID/pulse" 2>/dev/null || true
      ${pkgs.acl}/bin/setfacl -x u:gamer "/run/user/$MY_UID" 2>/dev/null || true
      echo ""
      echo "🔒 [Sandbox] Sessão encerrada: processos finalizados e permissões (ACLs) revogadas."
    }
    trap cleanup EXIT INT TERM

    # Grant temporary access only to required Wayland/PipeWire sockets
    ${pkgs.acl}/bin/setfacl -m u:gamer:rx "/run/user/$MY_UID" 2>/dev/null || true
    ${pkgs.acl}/bin/setfacl -m u:gamer:rx "/run/user/$MY_UID/pulse" 2>/dev/null || true
    ${pkgs.acl}/bin/setfacl -m u:gamer:rwx "$WAYLAND_SOCK" 2>/dev/null || true
    ${pkgs.acl}/bin/setfacl -m u:gamer:rwx "$PULSE_SOCK" 2>/dev/null || true

    sudo -u gamer \
      WAYLAND_SOCKET="$WAYLAND_SOCK" \
      PULSE_SOCKET="$PULSE_SOCK" \
      GAMEPAD_DEVS="$GAMEPADS" \
      ${sandboxInner} "$@"
  '';

  # "enviar-jogo" command: copies an installer/disc folder into a specific game box
  enviarJogoScript = pkgs.writeShellScriptBin "enviar-jogo" ''
    if [ -z "$1" ]; then
      echo "Usage: enviar-jogo <file-or-folder> [box-name]"
      exit 1
    fi
    BOX_NAME=$(echo "''${2:-default}" | tr -cd 'a-zA-Z0-9_-')
    [ -z "$BOX_NAME" ] && BOX_NAME="default"

    DEST="/home/gamer/Boxes/$BOX_NAME/Discos"
    sudo mkdir -p "$DEST"
    sudo cp -r --no-preserve=mode "$1" "$DEST/"
    sudo chown -R gamer:users "/home/gamer/Boxes/$BOX_NAME"
    echo "Done! Copied to $DEST"
  '';
in
{
  # --- Performance & Compositor ---
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # --- Steam ---
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
  };

  # --- Controller Support (Xbox, PlayStation, 8BitDo, Generic) ---
  hardware.xpadneo.enable = true;
  services.udev.packages = [ pkgs.game-devices-udev-rules ];
  services.udev.extraRules = ''
    # Concede rw ao usuário gamer apenas em dispositivos de controle (joystick)
    SUBSYSTEM=="input", ENV{ID_INPUT_JOYSTICK}=="1", RUN+="${pkgs.acl}/bin/setfacl -m u:gamer:rw $env{DEVNAME}"
    # Necessário para controles PlayStation/Switch/8BitDo via hidraw
    SUBSYSTEM=="hidraw", TAG=="uaccess", RUN+="${pkgs.acl}/bin/setfacl -m u:gamer:rw $env{DEVNAME}"
  '';

  # --- Dedicated Unprivileged Gaming User (NO 'input' or 'wheel' groups) ---
  users.users.gamer = {
    isNormalUser = true;
    description = "Isolated Gaming User";
    extraGroups = [ "video" "render" "audio" ];
  };

  # --- Passwordless Launch Permission (archring -> sandboxInner only) ---
  security.sudo.extraRules = [
    {
      users = [ "archring" ];
      commands = [
        {
          command = "${sandboxInner}";
          options = [ "NOPASSWD" "SETENV" ];
        }
      ];
    }
  ];

  # --- Global Gaming & Sandbox Tools ---
  environment.systemPackages = with pkgs; [
    lutris
    wineWow64Packages.stable
    winetricks
    zenity
    bubblewrap
    acl
    jogarScript
    enviarJogoScript
  ];
}
