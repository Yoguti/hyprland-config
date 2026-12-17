#!/usr/bin/env bash
# Troca o modo de teclado e mostra um aviso na tela.
#   kbmode.sh toggle  -> BR <-> EN (SUPER + SHIFT + SPACE)
#   kbmode.sh jp      -> liga/desliga japonês (SUPER + CTRL + SPACE)
#
# Com o fcitx5 rodando, ele controla tudo (keyboard-br, keyboard-us, mozc).
# Sem fcitx5, BR/EN usa os layouts do Hyprland (kb_layout = "br,us").

state="${XDG_RUNTIME_DIR:-/tmp}/kbmode-last-latin"

notify() {
    notify-send -a "Teclado" -t 1500 \
        -h string:x-dunst-stack-tag:kbmode \
        -h string:x-canonical-private-synchronous:kbmode \
        "$1" "$2"
}

show() {
    case "$1" in
        br)  notify "⌨  BR" "Português (ABNT2)" ;;
        us)  notify "⌨  EN" "English (US)" ;;
        jp)  notify "⌨  日本語" "Japonês (Mozc)" ;;
    esac
}

fcitx_on() { pgrep -x fcitx5 >/dev/null && command -v fcitx5-remote >/dev/null; }

fcitx_current() {
    case "$(fcitx5-remote -n)" in
        keyboard-us) echo us ;;
        mozc)        echo jp ;;
        *)           echo br ;;
    esac
}

fcitx_set() {
    case "$1" in
        br) fcitx5-remote -s keyboard-br ;;
        us) fcitx5-remote -s keyboard-us ;;
        jp) fcitx5-remote -s mozc ;;
    esac
    [ "$1" != jp ] && echo "$1" > "$state"
    show "$1"
}

case "$1" in
    toggle)
        if fcitx_on; then
            case "$(fcitx_current)" in
                us) fcitx_set br ;;
                br) fcitx_set us ;;
                jp) fcitx_set "$(cat "$state" 2>/dev/null || echo br)" ;;
            esac
        else
            hyprctl switchxkblayout all next >/dev/null
            keymap=$(hyprctl devices -j | jq -r '.keyboards[] | select(.main) | .active_keymap')
            case "$keymap" in
                *Brazil*) show br ;;
                *)        show us ;;
            esac
        fi
        ;;
    jp)
        if ! fcitx_on; then
            notify "⌨  Japonês indisponível" "Instale: sudo pacman -S fcitx5 fcitx5-mozc fcitx5-gtk fcitx5-qt"
            exit 1
        fi
        if [ "$(fcitx_current)" = jp ]; then
            fcitx_set "$(cat "$state" 2>/dev/null || echo br)"
        else
            fcitx_set jp
        fi
        ;;
    *)
        echo "uso: $0 toggle|jp" >&2
        exit 1
        ;;
esac
