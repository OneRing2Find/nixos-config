{ ... }: {
  programs.zsh.shellAliases = {
    # Archives
    unzip  = "ouch decompress";
    unrar  = "ouch decompress";
    untar  = "ouch decompress";
    zip    = "ouch compress";

    # System
    vi     = "nvim";
    vim    = "nvim";
    snvim  = "sudoedit";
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

    # Copy Terminal
    # Copia todo o histórico visível/scrollback do Kitty para o clipboard
    copyall = "kitty @ get-text --extent all | wl-copy";

    # Copia só a tela atual (sem scrollback)
    copyscreen = "kitty @ get-text --extent screen | wl-copy";
  };
}
