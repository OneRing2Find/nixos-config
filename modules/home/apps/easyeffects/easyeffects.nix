{ config, lib, pkgs, ... }:

{
  services.easyeffects = {
    enable = true;
  };

  home.activation.setupEasyEffectsDb = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    DB_DIR="$HOME/.config/easyeffects/db"
    mkdir -p "$DB_DIR"

    cp -n ${./db/easyeffectsrc} "$DB_DIR/easyeffectsrc"
    cp -n ${./db/autogainrc} "$DB_DIR/autogainrc"
    cp -n ${./db/limiterrc} "$DB_DIR/limiterrc"

    chmod 644 "$DB_DIR/"*rc
  '';
}
