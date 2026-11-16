{ pkgs, ... }: {
  home.packages = with pkgs; [
    # ==========================================================
    # CORE: Wayland / Hyprland Environment & Desktop Utilities
    # ==========================================================
    kitty                   # Fast, feature-rich GPU-accelerated terminal emulator
    ironbar                 # Customizable, modern Wayland status bar
    anyrun                  # Wayland-native application launcher and runner
    mako                    # Lightweight Wayland notification daemon
    libnotify               # Desktop notification utility (notify-send)
    wl-clipboard            # Wayland clipboard utilities (wl-copy, wl-paste)
    waypaper                # GUI wallpaper setter for Wayland
    mpvpaper                # Animated video wallpaper utility powered by mpv
    keepassxc               # Cross-platform password manager

    # ==========================================================
    # FILE MANAGER & STORAGE: File Management & Cloud Sync
    # ==========================================================
    nemo                    # Cinnamon's intuitive file manager
    nemo-fileroller         # Archive manager integration for Nemo
    gvfs                    # Virtual filesystem backend (trash, automount, network)
    dconf                   # Configuration storage system (required for Nemo settings)
    glib                    # Core application building blocks (GSettings/GIO backend)
    libsecret               # Library for storing and retrieving passwords/keyrings
    file-roller             # Graphical archive manager
    ffmpegthumbnailer       # Lightweight video thumbnailer for file managers
    rclone                  # Cloud storage sync and management CLI
    qbittorrent             # Feature-rich BitTorrent client

    # ==========================================================
    # CLI TOOLS: Modern Command-Line Utilities & System Tools
    # ==========================================================
    # bat                   # 'cat' clone with syntax highlighting and Git integration
    eza                     # Modern, colorful replacement for 'ls'
    zoxide                  # Smarter 'cd' command with directory jumping
    ripgrep                 # Extremely fast line-oriented search tool (modern 'grep')
    fd                      # Simple, fast, and user-friendly alternative to 'find'
    bottom                  # Graphical process/system monitor for the terminal (modern 'htop')
    dust                    # Intuitive disk usage analyzer (modern 'du')
    fastfetch               # Fast, customizable system information tool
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
    # MEDIA & AUDIO: Playback, Download & Audio Effects
    # ==========================================================
    mpv                     # Minimalist, powerful media player
    yt-dlp                  # Feature-rich command-line audio/video downloader
    cmus                    # Small, fast, and powerful console music player
    pavucontrol             # PulseAudio/PipeWire graphical volume control
    easyeffects             # Audio effects and equalizer suite for PipeWire
    cava                    # Cross-platform console-based audio visualizer

    # ==========================================================
    # SCREENSHOTS & GRAPHICS: Screen Capture, Drivers & 3D
    # ==========================================================
    grim                    # Wayland screenshot utility
    slurp                   # Interactive region selector for Wayland
    swappy                  # Wayland-native screenshot editing tool
    mesa                    # Open-source OpenGL and Vulkan (RADV) graphics drivers
    mesa-demos              # Collection of OpenGL/Mesa diagnostic tools (e.g., glxinfo)
    vulkan-tools            # Vulkan utilities and diagnostic tools (e.g., vulkaninfo)
    libva-vdpau-driver      # VDPAU backend for VA-API hardware video acceleration
    libvdpau-va-gl          # VDPAU driver with OpenGL/VA-API backend
    orca-slicer             # 3D printing slicer for FDM printers

    # ==========================================================
    # WEB & APPS: Browsers & Productivity
    # ==========================================================
    # firefox-esr             # Mozilla Firefox (Extended Support Release)

    # ==========================================================
    # LOOK & FEEL: Fonts, Icons & System Sounds
    # ==========================================================
    jetbrains-mono          # Monospace typeface designed for developers
    nerd-fonts.jetbrains-mono # JetBrains Mono patched with developer icons/glyphs
    papirus-icon-theme      # Modern, comprehensive SVG icon theme
    adwaita-icon-theme      # Standard GNOME fallback icon theme
    sound-theme-freedesktop # Standard freedesktop system sounds (e.g., camera shutter)
  ];
}
