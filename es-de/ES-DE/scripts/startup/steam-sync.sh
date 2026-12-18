#!/bin/bash
# Sincroniza os jogos instalados da Steam com o ES-DE.
# Roda sozinho toda vez que o ES-DE abre (pasta scripts/startup).
# Cria um atalho .sh por jogo em ROMs/steam e apaga os de jogos desinstalados.

ROMDIR="/mnt/hd/roms/steam"
LIBS=(
  "$HOME/.local/share/Steam/steamapps"
  "/mnt/hd/steam-games/steamapps"
)
MARK="# steam-sync appid="

mkdir -p "$ROMDIR"
declare -A keep

for lib in "${LIBS[@]}"; do
  for acf in "$lib"/appmanifest_*.acf; do
    [ -f "$acf" ] || continue
    appid=$(grep -m1 -oP '"appid"\s+"\K[0-9]+' "$acf")
    name=$(grep -m1 -oP '"name"\s+"\K[^"]+' "$acf")
    # ignora ferramentas (Proton, runtimes, redistribuiveis)
    case "$name" in
      Proton*|"Steam Linux Runtime"*|Steamworks*|"Steam Runtime"*) continue ;;
    esac
    clean=$(printf '%s' "$name" | sed 's/[™®©]//g; s#[/:*?"<>|]# #g; s/  */ /g; s/ *$//')
    file="$ROMDIR/$clean.sh"
    keep["$file"]=1
    if ! grep -qs "^$MARK$appid$" "$file"; then
      printf '#!/bin/bash\n%s%s\nsteam steam://rungameid/%s\n' "$MARK" "$appid" "$appid" > "$file"
      chmod +x "$file"
    fi
  done
done

# remove atalhos criados por este script para jogos que nao estao mais instalados
for f in "$ROMDIR"/*.sh; do
  [ -f "$f" ] || continue
  grep -qs "^$MARK" "$f" || continue
  [ -n "${keep[$f]}" ] || rm -f "$f"
done
