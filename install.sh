#!/usr/bin/env bash
# Restaura o setup num Arch recém-instalado (archinstall mínimo + git).
# Uso: git clone https://github.com/Yoguti/hyprland-config.git ~/dotfiles && ~/dotfiles/install.sh
set -euo pipefail
cd "$(dirname "$0")"

# 1. Pacotes oficiais (ignora os que não existem mais no repositório)
sudo pacman -Syu --needed --noconfirm stow base-devel git
comm -12 <(sort pkglist.txt) <(pacman -Slq | sort) | sudo pacman -S --needed --noconfirm -

# 2. yay + pacotes do AUR
if ! command -v yay >/dev/null; then
  tmp=$(mktemp -d)
  git clone https://aur.archlinux.org/yay-bin.git "$tmp/yay-bin"
  (cd "$tmp/yay-bin" && makepkg -si --noconfirm)
fi
yay -S --needed --noconfirm - < pkglist-aur.txt || echo "Alguns pacotes do AUR falharam; veja acima."

# 3. Configs: cria links simbólicos em ~/.config apontando para este repositório
for app in hypr waybar kitty rofi fcitx5; do
  if [ -e "$HOME/.config/$app" ] && [ ! -L "$HOME/.config/$app" ]; then
    mv "$HOME/.config/$app" "$HOME/.config/$app.orig.$(date +%s)"
  fi
  stow --target="$HOME" "$app"
done

# 4. Tela de login (SDDM + Sugar Candy): fica fora da home, precisa de sudo
sudo ./sddm/apply.sh

# 5. Wine: Direct3D via Vulkan. No OpenGL (padrão) o emulador do Fightcade
#    (FBNeo) fica com a tela preta na GTX 1060.
if command -v wine >/dev/null; then
  wine reg add 'HKCU\Software\Wine\Direct3D' /v renderer /d vulkan /f
fi

# 6. ES-DE: tema Art Book Next (do GitHub do autor) + nossas configs e artes
mkdir -p ~/ES-DE/themes ~/ES-DE/settings
if [ ! -d ~/ES-DE/themes/art-book-next-es-de ]; then
  git clone https://github.com/anthonycaccese/art-book-next-es-de.git ~/ES-DE/themes/art-book-next-es-de
fi
stow --target="$HOME" es-de   # custom_systems, scripts, theme-customizations (artes escolhidas)
# es_settings.xml: o ES-DE reescreve esse arquivo, então é uma cópia (não link).
# A senha do ScreenScraper fica fora do repo: coloque de novo no menu Scraper.
[ -f ~/ES-DE/settings/es_settings.xml ] || cp es-de-settings/es_settings.xml ~/ES-DE/settings/
# Atalhos (Fightcade) na pasta de ROMs do HD
if [ -d /mnt/hd/roms ]; then stow --target=/mnt/hd/roms es-de-roms; fi

mkdir -p ~/Pictures/Screenshots ~/Pictures/Wallpapers
echo "Pronto. Coloque seus wallpapers em ~/Pictures/Wallpapers e reinicie a sessão."
