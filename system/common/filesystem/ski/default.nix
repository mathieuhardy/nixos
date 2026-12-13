_:

let
  ski = import ./derivation.nix {
    version = "0.7.11";
    sha256 = "sha256:05kvmi1f364lsc7srj5svamf9b6ym7ds0dx0l1jqc6dxzb45r44v";
  };
in
{
  imports = [ "${ski}/nix/module.nix" ];

  programs.ski.enable = true;
}
