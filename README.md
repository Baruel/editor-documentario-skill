# Harness de edição de vídeo com IA

Um conjunto de instruções para um agente de código (feito para o Claude Code, mas é texto puro e serve a qualquer agente) editar vídeos falados para a câmera: cortar o bruto, tirar engasgos, suavizar transições, criar animações sincronizadas com a fala, escolher trilha sonora de artistas e encaixar a trilha na narração.

## Instalar no Claude Code

```
git clone https://github.com/Baruel/editor-documentario-skill ~/.claude/skills/editor-documentario
```

Abra uma sessão nova do Claude Code e peça: "edite este vídeo a partir do bruto em /caminho/gravacao.mov". O agente carrega `SKILL.md` e lê as referências conforme a etapa.

Para atualizar: `git -C ~/.claude/skills/editor-documentario pull`.

## Como se trabalha

O agente não assiste nem ouve o vídeo. Você assiste ao preview, comenta com minuto e impressão ("3:28 tem um engasgo", "0:20 a 0:26 está estático"), ele corrige e pede para você rever. São muitas rodadas, e é isso que leva à qualidade. O arquivo `referencias/guia-de-revisao.md` lista o que procurar.

## Preparo das ferramentas

Você não precisa instalar nada antes. A cada etapa o agente roda `ferramentas/preparar.sh` para aquela etapa, mostra o que falta e, com o seu sim, instala. Para ver tudo de uma vez:

```
~/.claude/skills/editor-documentario/ferramentas/preparar.sh tudo
```

O que o método usa:

- ffmpeg com zscale, lut3d, drawtext e libx264
- Python 3 com numpy
- whisper.cpp (`whisper-cli`) com o modelo large-v3 (3 GB), para a transcrição por palavra
- Node.js 20 ou mais novo, para o HyperFrames (baixado pelo npx na primeira execução)
- Uma conta na Epidemic Sound com chave de API, para a trilha
- Opcional: uma chave da ElevenLabs, para limpar a voz

As duas chaves são suas e você mesmo grava em `~/.config/editor-documentario/.env`:

```
EPIDEMIC_API_KEY=...
ELEVENLABS_API_KEY=...
```

O agente nunca pede a chave no chat. Com a chave da Epidemic gravada, ele registra o servidor MCP da trilha para você.

## O que tem aqui

- `SKILL.md`: princípios e fluxo de trabalho
- `referencias/metodo.md`: o método iterativo (assistir, comentar, corrigir, reassistir)
- `referencias/guia-de-revisao.md`: para você, que assiste: o que procurar no vídeo e como comentar
- `referencias/pilha.md`: as ferramentas usadas (HyperFrames, Epidemic Sound pelo MCP, whisper.cpp, ElevenLabs), com comandos e como configurar
- `referencias/`: uma página por assunto (cortes, transições, animações, trilha, qualidade, conferências, revisão)
- `ferramentas/`: quatro scripts pequenos de conferência e mixagem

As regras vieram de revisões reais. Onde houver um número (decibéis, milissegundos), ele é o ponto de partida que funcionou em um projeto, não uma lei: o autor do vídeo decide de ouvido e de olho.
