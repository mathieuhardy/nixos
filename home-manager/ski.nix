{ config, lib, ... }:

{
  # ────────────────────────────────────────────────────────────────────────────
  # Copy to configs:
  #   ~/.config/ski/settings.json
  # ────────────────────────────────────────────────────────────────────────────

  home.activation.skiConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    install -Dm644 ${./configs/ski/settings.json} ${config.xdg.configHome}/ski/settings.json
  '';
}
