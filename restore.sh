#!/bin/sh
# restore.sh - taasta SWORD arhiiv. Kasutus: ./restore.sh sword-2026-12-22.tar.zst
set -eu
ARCHIVE="${1:?kasutus: ./restore.sh sword-2026-12-22.tar.zst}"
[ -f "$ARCHIVE" ] || { echo "arhiivi ei ole: $ARCHIVE"; exit 1; }
if [ -d "$HOME/.sword" ]; then
  BAK="$HOME/.sword.bak-$(date +%Y%m%d-%H%M%S)"
  echo "olemasolev ~/.sword -> $BAK"
  mv "$HOME/.sword" "$BAK"
fi
mkdir -p "$HOME/.sword"
zstd -dc "$ARCHIVE" | tar -C "$HOME" -xf -
echo "taastatud. Kontroll:"
diatheke -b KJV -k "John 1:1" | head -1
