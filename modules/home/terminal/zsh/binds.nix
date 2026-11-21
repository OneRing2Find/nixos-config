# ============================================================================
# MODULE: ZSH - Aliases & Command Shortcuts
# DESCRIPTION: Command replacements, system shortcuts, and quick navigation.
# ============================================================================
{ ... }: {
  programs.zsh.shellAliases = {
    # Modern replacements
    ls     = "eza --icons --group-directories-first";
    ll     = "eza -lh --icons --group-directories-first";
    la     = "eza -lah --icons --group-directories-first";
    tree   = "eza --tree --icons";
    htop   = "btm";
    top    = "btm";
    du     = "dust";
    dig    = "doggo";
    grep   = "rg";
    find   = "fd";
    
    # Archives
    unzip  = "ouch decompress";
    unrar  = "ouch decompress";
    untar  = "ouch decompress";
    zip    = "ouch compress";
    
    # System
    vi     = "nvim";
    vim    = "nvim";
    snvim  = "sudoedit";
    # update = "sudo nixos-rebuild switch --flake /etc/nixos/#nixos";
    update = "sudo nixos-rebuild switch --flake ~/.config/nixos";
    clean  = "nix-collect-garbage -d && sudo nix-collect-garbage -d && sudo nix-store --optimise";
    clear  = "printf '\\033[2J\\033[3J\\033[H'";
    
    # Coreutils defaults
    mkdir  = "mkdir -p";
    cp     = "cp -iv";
    mv     = "mv -iv";
    rm     = "rm -v";
    ip     = "ip -c";
    
    # Quick Navigation
    desk   = "cd ~/Desktop";
    doc    = "cd ~/Documents";
    dow    = "cd ~/Downloads";
    mus    = "cd ~/Music";
    pic    = "cd ~/Pictures";
    vid    = "cd ~/Videos";
    pub    = "cd ~/Public";
    tpl    = "cd ~/Templates";
    ni     = "cd ~/.config/nixos";
    conf   = "cd ~/.config/";
  };
}
