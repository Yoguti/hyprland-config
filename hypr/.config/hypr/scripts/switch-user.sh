#!/bin/bash
# Troca de usuario sem fechar a sessao: abre a tela de login do SDDM.
# A sessao atual continua rodando; para voltar, entre de novo com seu usuario.
# Se o hyprlock estiver instalado, bloqueia a tela antes, para ninguem voltar
# para esta sessao com Ctrl+Alt+F<n> sem senha.

if command -v hyprlock >/dev/null; then
  pidof hyprlock >/dev/null || hyprlock &
  sleep 0.5
fi

busctl --system call org.freedesktop.DisplayManager \
  "${XDG_SEAT_PATH:-/org/freedesktop/DisplayManager/Seat0}" \
  org.freedesktop.DisplayManager.Seat SwitchToGreeter
