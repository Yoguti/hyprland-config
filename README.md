# dotfiles (Hyprland no Arch)

Configs de Hyprland (Lua), Waybar, Kitty e Rofi, mais a lista de pacotes.

## Instalar num Arch novo

Depois do `archinstall` (perfil mínimo), com rede funcionando:

```sh
sudo pacman -S git
git clone https://github.com/Yoguti/hyprland-config.git ~/dotfiles
~/dotfiles/install.sh
```

O script instala os pacotes de `pkglist.txt` (oficiais) e `pkglist-aur.txt` (AUR, via yay)
e liga cada pasta em `~/.config` com GNU Stow, então editar `~/.config/hypr/...` edita o repositório.

## Atualizar o backup

```sh
cd ~/dotfiles
pacman -Qqen > pkglist.txt; pacman -Qqem | grep -v -- -debug$ > pkglist-aur.txt
git add -A && git commit -m "atualiza" && git push
```

Os wallpapers não estão no repositório.
