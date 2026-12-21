_:

let
  ski = import ./derivation.nix {
    version = "0.7.11";
    sha256 = "sha256:1wy643cbbnca887m433j4hv2bxn4529rc7gznig30l8241kbjzan";
  };
in
{
  imports = [ "${ski}/nix/module.nix" ];

  programs.ski.enable = true;
}
