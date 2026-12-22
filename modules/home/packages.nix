# ============================================================================
# MODULE: Home Packages
# DESCRIPTION: User-level CLI utilities, GUI apps, icons, and desktop tools.
# ============================================================================
{ pkgs, ... }: {
  home.packages = with pkgs; [
    # ==========================================================
    # CORE: Wayland / Hyprland Environment & Desktop Utilities
    # ==========================================================
    ironbar                 # Customizable, modern Wayland status bar
    anyrun                  # Wayland-native application launcher and runner
    mako                    # Lightweight Wayland notification daemon
    libnotify               # Desktop notification utility (notify-send)
    wl-clipboard            # Wayland clipboard utilities (wl-copy, wl-paste)
    cliphist
    waypaper                # GUI wallpaper setter for Wayland
    mpvpaper                # Animated video wallpaper utility powered by mpv
    keepassxc               # Cross-platform password manager

    # ==========================================================
    # FILE MANAGER & STORAGE: File Management & Downloads
    # ==========================================================
    nemo                    # Cinnamon's intuitive file manager
    nemo-fileroller         # Archive manager integration for Nemo
    dconf                   # Configuration storage system (required for Nemo settings)
    glib                    # Core application building blocks (GSettings/GIO backend)
    libsecret               # Library for storing and retrieving passwords/keyrings
    file-roller             # Graphical archive manager
    ffmpegthumbnailer       # Lightweight video thumbnailer for file managers
    webp-pixbuf-loader
    feh
    qbittorrent             # Feature-rich BitTorrent client
    filezilla

    # ==========================================================
    # CLI TOOLS: Modern Command-Line Utilities & System Tools
    # ==========================================================
    eza                     # Modern, colorful replacement for 'ls'
    ripgrep                 # Extremely fast line-oriented search tool (modern 'grep')
    fd                      # Simple, fast, and user-friendly alternative to 'find'
    bottom                  # Graphical process/system monitor for the terminal (modern 'htop')
    dust                    # Intuitive disk usage analyzer (modern 'du')
    nh                      # Yet another Nix CLI helper (friendly wrapper for Nix commands)
    tree-sitter             # Incremental parsing system for programming tools
    nmap                    # Network discovery and security auditing scanner
    doggo                   # Modern command-line DNS client (modern 'dig')

    # ==========================================================
    # ARCHIVE & COMPRESSION: CLI Compression Utilities
    # ==========================================================
    p7zip                   # 7-Zip file archiver
    zip                     # Traditional ZIP archive creator
    unrar                   # RAR archive extractor
    ouch                    # Painless compression and decompression utility
    pigz                    # Parallel implementation of gzip for multi-core compression

    # ==========================================================
    # MEDIA & AUDIO: Playback, Download & Audio Control
    # ==========================================================
    yt-dlp                  # Feature-rich command-line audio/video downloader
    cmus                    # Small, fast, and powerful console music player
    pavucontrol             # PulseAudio/PipeWire graphical volume control
    cava                    # Cross-platform console-based audio visualizer


    wireguard-tools

    # ==========================================================
    # SCREENSHOTS & GRAPHICS: Screen Capture, Diagnostics & 3D
    # ==========================================================
    grim                    # Wayland screenshot utility
    slurp                   # Interactive region selector for Wayland
    swappy                  # Wayland-native screenshot editing tool
    mesa-demos              # Collection of OpenGL/Mesa diagnostic tools (e.g., glxinfo)
    vulkan-tools            # Vulkan utilities and diagnostic tools (e.g., vulkaninfo)
    orca-slicer             # 3D printing slicer for FDM printers

    prismlauncher

    # ==========================================================
    # LOOK & FEEL: Icons & System Sounds
    # ==========================================================
    papirus-icon-theme      # Modern, comprehensive SVG icon theme
    adwaita-icon-theme      # Standard GNOME fallback icon theme
    sound-theme-freedesktop # Standard freedesktop system sounds (e.g., camera shutter)
  ];

  # ==========================================================================
  # MANAGED ELSEWHERE (Do not duplicate here)
  # ==========================================================================
  # - kitty                      -> modules/home/terminal/kitty.nix (programs.kitty.enable)
  # - zoxide                     -> modules/home/terminal/zsh/plugins.nix (programs.zoxide.enable)
  # - fastfetch                  -> modules/home/terminal/zsh/fastfetch.nix (programs.fastfetch.enable)
  # - rclone                     -> modules/home/terminal/rclone.nix (used directly by systemd user services)
  # - easyeffects                -> modules/home/apps/easyeffects/easyeffects.nix (services.easyeffects.enable)
  # - gvfs                       -> modules/nixos/core/services.nix (services.gvfs.enable)
  # - nerd-fonts.jetbrains-mono  -> modules/nixos/desktop/theme.nix (stylix.fonts.monospace)
  # - mesa / VA-API drivers      -> modules/nixos/hardware/amdgpu.nix (hardware.graphics.enable)
}
