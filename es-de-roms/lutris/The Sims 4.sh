#!/bin/bash
# Abre The Sims 4 pelo Lutris (id 6 em `lutris -lo`) e espera o jogo fechar,
# porque o comando do Lutris volta na hora.
lutris lutris:rungameid/6 &
for i in $(seq 60); do pgrep -f -i ts4_x64 >/dev/null && break; sleep 2; done
while pgrep -f -i ts4_x64 >/dev/null; do sleep 3; done
