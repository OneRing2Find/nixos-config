# ============================================================================
# MODULE: Git
# DESCRIPTION: Version control system identity and behavior.
# ============================================================================
{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "OneRing2Find";
        email = "onering2find@proton.me"; # Confira se não faltou o @ aqui
      };
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
    };
  };

  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
  };
}
