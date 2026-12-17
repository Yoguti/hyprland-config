#!/usr/bin/env bash
# nightlight via hyprsunset. uso: up | down | toggle | set <K> | restore | status | menu
MIN=2500; MAX=6500; STEP=250; DEFAULT=4000
STATE="${XDG_CACHE_HOME:-$HOME/.cache}/nightlight"
mkdir -p "$(dirname "$STATE")"
read -r CUR LAST 2>/dev/null < "$STATE"
CUR=${CUR:-$MAX}; LAST=${LAST:-$DEFAULT}

ensure() {
  pgrep -x hyprsunset >/dev/null && return
  setsid -f hyprsunset >/dev/null 2>&1
  for _ in $(seq 20); do hyprctl hyprsunset identity >/dev/null 2>&1 && return; sleep 0.1; done
}
apply() {
  local t=$1
  (( t < MIN )) && t=$MIN; (( t > MAX )) && t=$MAX
  ensure
  if (( t >= MAX )); then hyprctl hyprsunset identity >/dev/null
  else hyprctl hyprsunset temperature "$t" >/dev/null; LAST=$t; fi
  echo "$t $LAST" > "$STATE"
  # no 'restore' (autostart) não sinaliza: se o waybar ainda não instalou o handler,
  # SIGRTMIN+8 tem ação padrão "terminar" e mata o waybar no boot
  [[ $MODE != restore ]] && pkill -RTMIN+8 waybar 2>/dev/null
}

MODE=$1
case "$1" in
  up)      apply $((CUR - STEP)) ;;   # mais quente
  down)    apply $((CUR + STEP)) ;;
  toggle)  if (( CUR >= MAX )); then apply "$LAST"; else apply $MAX; fi ;;
  set)     apply "${2:-$DEFAULT}" ;;
  restore) apply "$CUR" ;;
  status)
    pct=$(( (MAX - CUR) * 100 / (MAX - MIN) ))
    if (( CUR >= MAX )); then cls=off; txt="󰌶 off"; else cls=on; txt="󰌵 ${pct}%"; fi
    printf '{"text":"%s","class":"%s","tooltip":"nightlight %sK — scroll ajusta, clique liga/desliga"}\n' "$txt" "$cls" "$CUR" ;;
  menu)
    choice=$(printf '%s\n' "off" "leve (5000K)" "médio (4000K)" "forte (3200K)" "máximo (2500K)" \
      | rofi -dmenu -i -p "redshift")
    case "$choice" in
      off*) apply $MAX ;; leve*) apply 5000 ;; médio*) apply 4000 ;;
      forte*) apply 3200 ;; máx*) apply 2500 ;;
      *[0-9]*) apply "${choice//[^0-9]/}" ;;   # digitar ex: 3700
    esac ;;
  *) echo "uso: $0 up|down|toggle|set K|restore|status|menu"; exit 1 ;;
esac
