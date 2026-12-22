{ config, pkgs, ... }:

{
  services.openssh = {
    enable = true;
    openFirewall = true; # já é true por padrão, mas deixa explícito

    settings = {
      PasswordAuthentication = true; # mude para false após configurar chaves SSH
      PermitRootLogin = "no";        # bloqueia login direto como root
      KbdInteractiveAuthentication = false;
    };
  };
}
