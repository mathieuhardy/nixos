{ pkgs, ... }:

let
  lazycut = pkgs.callPackage ./derivation.nix { };
in
{
  environment.systemPackages = [ lazycut ];
}
