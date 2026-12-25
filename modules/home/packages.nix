# ============================================================================
# MODULE: Home Packages (Prism Launcher configured for NixOS / Hyprland)
# ============================================================================
{ pkgs, ... }:
let
  prismlauncherWrapped = pkgs.prismlauncher.override {
    additionalLibs = with pkgs; [
      libGL
      libGLU
      vulkan-loader
      glfw3-minecraft
      wayland
      libxkbcommon
      libdecor
      libX11
      libXcursor
      libXrandr
      libXi
      libXext
      libXinerama
      libXxf86vm
      mesa
    ];
    jdks = with pkgs; [
      jdk21
      jdk25
    ];
  };
in
{
  home.packages = with pkgs; [
    # ==========================================================
    # CORE: Wayland / Hyprland Environment & Desktop Utilities
    # ==========================================================
    ironbar
    anyrun
    mako
    libnotify
    wl-clipboard
    cliphist
    waypaper
    mpvpaper
    keepassxc

    # ==========================================================
    # FILE MANAGER & STORAGE
    # ==========================================================
    dconf
    glib
    libsecret
    file-roller
    ffmpegthumbnailer
    webp-pixbuf-loader
    swayimg
    qbittorrent
    gvfs

    # ==========================================================
    # CLI TOOLS
    # ==========================================================
    nh
    tree-sitter
    nmap

    # ==========================================================
    # ARCHIVE & COMPRESSION
    # ==========================================================
    p7zip
    zip
    unrar
    pigz

    # ==========================================================
    # MEDIA & AUDIO
    # ==========================================================
    yt-dlp
    cmus
    pavucontrol
    cava

    # ==========================================================
    # SCREENSHOTS & GRAPHICS
    # ==========================================================
    grim
    slurp
    swappy
    mesa-demos
    vulkan-tools
    orca-slicer
    prismlauncherWrapped

    # ==========================================================
    # LOOK & FEEL
    # ==========================================================
    papirus-icon-theme
    adwaita-icon-theme
    sound-theme-freedesktop

    coreutils
    btop
    rclone
    gvfs
  ];
}
