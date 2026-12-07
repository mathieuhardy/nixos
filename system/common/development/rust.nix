{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    cargo
    cargo-llvm-cov
    cargo-nextest
    mold
    rust-analyzer
    rustup
  ];
}
