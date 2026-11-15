# ============================================================================
# MODULE: Git
# DESCRIPTION: Version control system identity and behavior.
# ============================================================================
{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    userName = "OneRing2Find";
    userEmail = "onering2find@proton.me";

  extraConfig = {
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
