#!/bin/sh
# Reforço conservador da trilha para alto-falante de celular, que não reproduz abaixo de uns 300 Hz.
# Não aumenta o subgrave: gera harmônicos do grave nas faixas que o celular toca e dá um realce leve nos médios.
# Uso: ./reforco_celular.sh trilha.m4a saida.m4a      (rode ANTES de nivelar_trilha.py; só na música, nunca na voz)
# Ao fim imprime o nível da música inteira e só da faixa do celular, antes e depois.
set -e
F="[0:a]asplit=3[d][h][h2];\
[h]lowpass=f=120,lowpass=f=120,volume=12dB,asoftclip=type=tanh,highpass=f=170,highpass=f=170,lowpass=f=600,volume=-1.5dB[hh];\
[h2]lowpass=f=160,lowpass=f=160,volume=12dB,asoftclip=type=tanh,highpass=f=300,highpass=f=300,lowpass=f=900,volume=0dB[hh2];\
[d]equalizer=f=220:t=q:w=0.9:g=6.5,equalizer=f=500:t=q:w=0.7:g=3,highshelf=f=300:t=q:w=0.5:g=2[e];\
[e][hh][hh2]amix=inputs=3:normalize=0[o]"
ffmpeg -nostdin -v error -y -i "$1" -filter_complex "$F" -map "[o]" -b:a 192k "$2"
med() { ffmpeg -hide_banner -nostdin -i "$1" -af "$2volumedetect" -f null - 2>&1 | sed -n 's/.*mean_volume: \([-0-9.]*\).*/\1/p'; }
echo "música inteira:        antes $(med "$1" "") dB, depois $(med "$2" "") dB"
echo "faixa do celular >300: antes $(med "$1" "highpass=f=300,highpass=f=300,") dB, depois $(med "$2" "highpass=f=300,highpass=f=300,") dB"
echo "A música inteira sobe sem o nivelamento. Rode nivelar_trilha.py em seguida: ele devolve o volume contra a voz e mantém o ganho na faixa do celular."
