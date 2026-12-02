{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    file-roller # Archive manager
    gparted
    xarchiver
    xdg-user-dirs
  ];

  programs = {
    nix-ld = {
      enable = true;
      libraries = [ ];
    };
  };
}
