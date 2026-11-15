{ pkgs, ... }: {

  home.packages = with pkgs; [

    # ==========================================================
    # CORE: Base do ambiente Wayland / Hyprland
    # ==========================================================
    kitty            # Emulador de terminal rápido e estável
    ironbar
    anyrun
    libnotify            # Utilitário para notificações (notify-send)
    wl-clipboard         # Utilitários de clipboard (wl-copy, wl-paste)

    mpvpaper
    waypaper

    keepassxc

    # ==========================================================
    # FILE MANAGER & STORAGE: Gestão de arquivos e automount
    # ==========================================================
    nemo                 # Gerenciador de arquivos (estilo Cinnamon, intuitivo)
    nemo-fileroller      # Integração com compactadores de arquivos para o Nemo
    gvfs                 # Backend necessário para o Nemo gerenciar lixeira e montagem
    dconf                # Sistema de armazenamento de configurações (essencial para o Nemo)
    file-roller          # Compactador/Descompactador gráfico de arquivos
    ffmpegthumbnailer    # Gerador de miniaturas de vídeo para o Nemo
    glib
    libsecret

    qbittorrent
    
    # ==========================================================
    # CLI TOOLS: Utilitários modernos em linha de comando (Foco em Rust)
    # ==========================================================
    # bat                  # Clone do 'cat' com syntax highlighting
    eza                  # Substituto moderno e colorido para o 'ls'
    zoxide               # Navegação inteligente de diretórios (cd aprimorado)
    ripgrep              # Busca de texto extremamente rápida (grep moderno)
    fd                   # Busca de arquivos simples e rápida (find moderno)
    bottom               # Monitor de sistema gráfico para terminal (htop moderno)
    p7zip                # Ferramenta de compressão 7z
    zip                  # Compactador zip tradicional
    unrar                # Extração de arquivos RAR
    ouch                 # Compressão e descompressão simplificada
    pigz
    tree-sitter
    dust                 # Analisador de uso de disco (du aprimorado)
    nmap                 # Scanner de rede e segurança
    doggo                # Cliente DNS moderno (dig moderno)
    fastfetch

    easyeffects

    # ==========================================================
    # MEDIA & WEB: Navegação e multimídia
    # ==========================================================
    mpv                  # Player de vídeo minimalista e potente
    mpvpaper             # Papéis de parede animados via mpv
    yt-dlp               # Download de vídeos do YouTube e outros sites
    pavucontrol          # Controle de áudio (GUI para PipeWire/PulseAudio)
    cmus
    swappy               # Edição rápida de prints/screenshots
    nh                   # Wrapper amigável para comandos Nix
    cava
    firefox-esr          # Navegador Firefox (Versão estável de longo suporte)
    rclone

    mesa          # Drivers OpenGL e Vulkan (RADV) nativos
    libva-vdpau-driver
    libvdpau-va-gl        # Backend VDPAU para VA-API
    mesa-demos
    vulkan-tools

    orca-slicer

    # ==========================================================
    # HARDWARE & WAYLAND UTILS: Captura de tela e notificações
    # ==========================================================
    grim                 # Captura de imagens no Wayland
    slurp                # Seleção de região da tela
    sound-theme-freedesktop # Sons de sistema (para o barulho de obturador da câmera)
    mako                 # Daemon de notificações leve para Wayland

    # ==========================================================
    # LOOK & FEEL: Fontes e Ícones
    # ==========================================================
    jetbrains-mono       # Fonte para código
    nerd-fonts.jetbrains-mono # Fonte com ícones integrados
    papirus-icon-theme   # Pacote de ícones moderno e completo
    adwaita-icon-theme   # Ícones padrão (fallback de sistema)
  ];
}
