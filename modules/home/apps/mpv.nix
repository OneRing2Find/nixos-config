# modules/home/terminal/mpv.nix
{ pkgs, ... }:
{
  programs.mpv = {
    enable = true;
    config = {
      profile = "gpu-hq";
      vo = "gpu-next";
      hwdec = "auto";
    };
  };
}
