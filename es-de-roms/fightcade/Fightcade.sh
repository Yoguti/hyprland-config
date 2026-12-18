#!/bin/bash
# Abre o Fightcade pelo ES-DE e só devolve o controle quando ele fechar
# (o launcher original roda em segundo plano e sai na hora).
/opt/fightcade2/Fightcade2.sh
sleep 3
while pgrep -f fc2-electron >/dev/null; do sleep 2; done
