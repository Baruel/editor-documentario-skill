#!/bin/sh
# Confere se as ferramentas de uma etapa estão instaladas e diz o que falta e como instalar. Não instala nada sozinho.
# Uso: ./preparar.sh [corte|animacao|trilha|voz|tudo]     (padrão: tudo)
# Chaves: procura em variáveis de ambiente, depois em ./.env e em ~/.config/editor-documentario/.env. Nunca imprime o valor.
etapa="${1:-tudo}"; falta=0
case "$(uname -s)" in
  Darwin) so=mac ;;
  *) if command -v pacman >/dev/null 2>&1; then so=arch; elif command -v apt-get >/dev/null 2>&1; then so=debian; else so=outro; fi ;;
esac
ok()   { printf '  ok     %s\n' "$1"; }
ruim() { printf '  FALTA  %s\n         como resolver: %s\n' "$1" "$2"; falta=$((falta + 1)); }
dica() { eval "printf '%s' \"\$$1_$so\""; }
tem()  { command -v "$1" >/dev/null 2>&1; }
chave() {  # chave NOME: devolve 0 se existir em algum lugar
  eval "v=\${$1:-}"; [ -n "$v" ] && return 0
  for f in ./.env "$HOME/.config/editor-documentario/.env"; do [ -f "$f" ] && grep -q "^$1=." "$f" && return 0; done
  return 1
}
ffmpeg_mac="brew install ffmpeg"; ffmpeg_arch="sudo pacman -S ffmpeg"; ffmpeg_debian="sudo apt-get install ffmpeg"; ffmpeg_outro="instale o ffmpeg pelo gerenciador de pacotes do sistema"
numpy_mac="python3 -m pip install numpy"; numpy_arch="sudo pacman -S python-numpy"; numpy_debian="sudo apt-get install python3-numpy"; numpy_outro="python3 -m pip install numpy"
node_mac="brew install node"; node_arch="sudo pacman -S nodejs npm"; node_debian="sudo apt-get install nodejs npm"; node_outro="instale o Node.js 20 ou mais novo"
whisper_mac="brew install whisper-cpp"; whisper_arch="instale whisper.cpp pelo AUR (yay -S whisper.cpp)"; whisper_debian="compile: git clone https://github.com/ggml-org/whisper.cpp && cmake -B build && cmake --build build -j"; whisper_outro="compile o whisper.cpp: https://github.com/ggml-org/whisper.cpp"

base() {
  echo "Base (todas as etapas)"
  if tem ffmpeg && tem ffprobe; then
    ok "ffmpeg e ffprobe"
    f="$(ffmpeg -hide_banner -filters 2>/dev/null)"; e="$(ffmpeg -hide_banner -encoders 2>/dev/null)"
    for x in zscale lut3d drawtext silencedetect; do
      echo "$f" | grep -q " $x " && ok "filtro $x" || ruim "filtro $x do ffmpeg" "use um ffmpeg completo (com libzimg e freetype); o do gerenciador de pacotes costuma ter"
    done
    echo "$e" | grep -q libx264 && ok "codificador libx264" || ruim "libx264 no ffmpeg" "use um ffmpeg com libx264"
  else ruim "ffmpeg e ffprobe" "$(dica ffmpeg)"; fi
  if tem python3; then ok "python3"; python3 -c "import numpy" 2>/dev/null && ok "numpy" || ruim "numpy" "$(dica numpy)"
  else ruim "python3" "instale o Python 3.10 ou mais novo"; fi
}
corte() {
  echo "Corte (transcrição por ilha)"
  w=""; for c in whisper-cli whisper-cpp; do tem $c && w=$c && break; done
  [ -n "$w" ] && ok "whisper.cpp ($w)" || ruim "whisper.cpp (whisper-cli)" "$(dica whisper)"
  m="${WHISPER_MODEL:-}"
  if [ -z "$m" ]; then for d in "$HOME/.cache/whisper" "$HOME/.local/share/whisper" "$HOME/whisper.cpp/models" /usr/share/whisper.cpp-model-large-v3 /usr/share/whisper.cpp/models /opt/homebrew/share/whisper-cpp ./models; do
    for f in "$d"/ggml-large-v3*.bin; do [ -f "$f" ] && m="$f" && break 2; done; done; fi
  [ -n "$m" ] && [ -f "$m" ] && ok "modelo large-v3 ($m)" || ruim "modelo ggml-large-v3.bin (3 GB)" "mkdir -p ~/.cache/whisper && curl -L -o ~/.cache/whisper/ggml-large-v3.bin https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3.bin   (ou aponte WHISPER_MODEL para o arquivo)"
}
animacao() {
  echo "Animação e montagem (HyperFrames)"
  if tem node && tem npx; then
    v="$(node -v | sed 's/^v//; s/\..*//')"
    [ "$v" -ge 20 ] 2>/dev/null && ok "Node.js $(node -v)" || ruim "Node.js 20 ou mais novo (tem $(node -v))" "$(dica node)"
    ok "npx (o HyperFrames é baixado na primeira execução: npx --yes hyperframes@0.8.149 --version)"
  else ruim "Node.js e npx" "$(dica node)"; fi
}
trilha() {
  echo "Trilha (Epidemic Sound)"
  chave EPIDEMIC_API_KEY && ok "EPIDEMIC_API_KEY encontrada" || ruim "EPIDEMIC_API_KEY" "crie a chave na sua conta da Epidemic Sound (https://developers.epidemicsound.com/docs/mcp/) e grave você mesmo em ~/.config/editor-documentario/.env como EPIDEMIC_API_KEY=..."
  if tem claude; then
    claude mcp list 2>/dev/null | grep -qi epidemic && ok "servidor MCP epidemic-sound registrado" || ruim "servidor MCP epidemic-sound" "com a chave carregada no ambiente: claude mcp add --transport http epidemic-sound https://www.epidemicsound.com/a/mcp-service/mcp --header \"Authorization: Bearer \$EPIDEMIC_API_KEY\""
  else echo "  aviso  comando claude não encontrado; o registro do MCP vale só para o Claude Code"; fi
}
voz() {
  echo "Voz (isolador da ElevenLabs, opcional)"
  chave ELEVENLABS_API_KEY && ok "ELEVENLABS_API_KEY encontrada" || ruim "ELEVENLABS_API_KEY" "crie a chave em https://elevenlabs.io e grave você mesmo em ~/.config/editor-documentario/.env como ELEVENLABS_API_KEY=...  (sem ela, pule o tratamento de voz ou use um redutor de ruído local)"
  python3 -c "import requests" 2>/dev/null && ok "requests (Python)" || ruim "requests (Python)" "python3 -m pip install requests"
}
case "$etapa" in
  corte) base; corte ;;
  animacao) base; animacao ;;
  trilha) base; trilha ;;
  voz) base; voz ;;
  tudo) base; corte; animacao; trilha; voz ;;
  *) echo "etapa desconhecida: $etapa (use corte, animacao, trilha, voz ou tudo)"; exit 2 ;;
esac
[ "$falta" -eq 0 ] && echo "Tudo pronto para: $etapa" || echo "$falta item(ns) faltando para: $etapa"
exit $((falta > 0))
