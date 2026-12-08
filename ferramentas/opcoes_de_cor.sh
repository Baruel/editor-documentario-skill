#!/bin/sh
# Monta uma prancha com várias opções de cor sobre o MESMO quadro, cada uma com uma letra, para o autor escolher.
# Uso: ./opcoes_de_cor.sh quadro.png prancha.png opcaoA.cube opcaoB.cube ...
# A primeira célula é sempre o quadro sem ajuste. Cada .cube é uma LUT 3D; o nome do arquivo vira o rótulo.
# As opções em tamanho cheio ficam ao lado da prancha (prancha-NOME.png). Precisa de ffmpeg com drawtext.
set -e
quadro="$1"; saida="$2"; shift 2
base="${saida%.png}"
cel() { printf "[%s]scale=960:540,drawbox=0:0:960:54:black@0.6:fill,drawtext=text='%s':fontcolor=white:fontsize=30:x=16:y=12[c%s];" "$1" "$2" "$1"; }
entradas="-i $quadro"; filtro="$(cel 0 'original sem ajuste')"; n=1
for lut in "$@"; do
  nome="$(basename "${lut%.cube}")"
  ffmpeg -v error -y -i "$quadro" -vf "lut3d=file=$lut:interp=tetrahedral" "$base-$nome.png"
  entradas="$entradas -i $base-$nome.png"; filtro="$filtro$(cel $n "$nome")"; n=$((n + 1))
done
if [ $((n % 2)) -eq 1 ]; then filtro="${filtro}color=black:s=960x540[c$n];"; n=$((n + 1)); fi
linhas=""; i=0; r=0
while [ $i -lt $n ]; do filtro="${filtro}[c$i][c$((i + 1))]hstack[r$r];"; linhas="$linhas[r$r]"; i=$((i + 2)); r=$((r + 1)); done
if [ $r -gt 1 ]; then filtro="${filtro}${linhas}vstack=$r"; else filtro="${filtro}[r0]null"; fi
ffmpeg -v error -y $entradas -filter_complex "$filtro" -frames:v 1 "$saida"
echo "prancha: $saida"
