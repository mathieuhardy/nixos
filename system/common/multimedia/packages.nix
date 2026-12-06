{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    imagemagick
    mpv
    vlc
  ];
}
