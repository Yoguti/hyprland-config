#!/bin/bash
# Aplica o tema do SDDM (Sugar Candy) a partir deste repositório.
#   sudo ./apply.sh                 -> usa sddm/background.jpg (ou o fundo padrão do tema)
#   sudo ./apply.sh ~/foto.png      -> troca o wallpaper e aplica
# O SDDM não consegue ler a sua home, por isso a imagem é copiada pra pasta do tema.
set -e
[ "$EUID" -eq 0 ] || { echo "Rode com sudo: sudo $0 $*"; exit 1; }

here="$(cd "$(dirname "$0")" && pwd)"
theme=/usr/share/sddm/themes/sugar-candy
[ -d "$theme" ] || { echo "Sugar Candy não instalado: yay -S sddm-sugar-candy-git"; exit 1; }

if [ -n "$1" ]; then
  cp "$1" "$here/background.jpg"   # guarda no repo também
  chown --reference="$here" "$here/background.jpg"
fi

if [ -f "$here/background.jpg" ]; then
  install -Dm644 "$here/background.jpg" "$theme/Backgrounds/custom.jpg"
else
  cp "$theme/Backgrounds/Mountain.jpg" "$theme/Backgrounds/custom.jpg"  # fundo padrão do tema
fi
install -Dm644 "$here/theme.conf.user"   "$theme/theme.conf.user"
install -Dm644 "$here/sddm.conf"         /etc/sddm.conf.d/theme.conf
echo "Pronto. Teste sem sair da sessão: sddm-greeter --test-mode --theme $theme"
