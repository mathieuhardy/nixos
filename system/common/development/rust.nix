{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    cargo
    cargo-llvm-cov
    cargo-nextest
    mold
    release-plz
    rust-analyzer
    rustup
  ];
}
