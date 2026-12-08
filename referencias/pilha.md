# A pilha de ferramentas usada

Estas são as ferramentas com que o método foi feito, e para que cada uma serve. Dá para trocar qualquer uma por equivalente; as regras das outras páginas não mudam.

| Ferramenta | Para quê |
|---|---|
| **Claude Code** | O agente que executa tudo, com subagentes em paralelo para os blocos de animação |
| **HyperFrames** | Montador: o vídeo é uma página HTML com linhas do tempo GSAP; tem preview no navegador, verificador e render |
| **GSAP** | Biblioteca de animação usada dentro dos blocos |
| **ffmpeg / ffprobe** | Recorte do bruto, conversão de cor, junção, medições de duração e volume, quadros para conferência |
| **whisper.cpp** (`whisper-cli`, modelo large-v3) | Transcrição por ilha com tempo por palavra |
| **Python + numpy** | Pipeline de corte, análise de áudio (tom, energia), nivelamento da trilha, LUT de cor |
| **Epidemic Sound** (servidor MCP) | Busca de faixas de artistas, busca por semelhança, edição da faixa na duração e download |
| **ElevenLabs** (isolador de voz) | Limpeza da voz do bruto, uma vez |

## HyperFrames

Montador por código da HeyGen. Fixe a versão para o render repetir o preview (o projeto usou a 0.8.149).

```
npx --yes hyperframes@0.8.149 preview --background --port=3011 .     # preview no navegador
npx --yes hyperframes@0.8.149 lint .                                  # verificador
npx --yes hyperframes@0.8.149 snapshot --at 12.5 -o quadros --describe false --no-end   # quadro parado
```

Como o projeto se organiza:

- `index.html` é **gerado** por um script (`build.py`) a partir do corte, da lista de blocos, das janelas de rosto, das pausas e dos sons. Ninguém edita o `index.html` à mão.
- Cada bloco de animação é um arquivo HTML próprio com uma linha do tempo GSAP pausada, registrada em `window.__timelines`.
- Vídeos e áudios entram como elementos com `data-start`, `data-duration` e `data-media-start`.
- O plugin de HyperFrames para o Claude Code traz as skills de composição e animação; instale se for usar esse montador.

## Epidemic Sound pelo MCP

A biblioteca tem um servidor MCP oficial (documentação: https://developers.epidemicsound.com/docs/mcp/). Precisa de uma chave de API da sua conta. Grave a chave em `~/.config/editor-documentario/.env` (`EPIDEMIC_API_KEY=...`) e registre o servidor no Claude Code, carregando a chave desse arquivo:

```
set -a; . ~/.config/editor-documentario/.env; set +a
claude mcp add --transport http epidemic-sound https://www.epidemicsound.com/a/mcp-service/mcp \
  --header "Authorization: Bearer $EPIDEMIC_API_KEY"
```

As chamadas que o método usa:

| Chamada | Uso |
|---|---|
| `SearchRecordings` | Busca por termo, humor e filtros |
| `SearchSimilarToRecording` | Faixas parecidas com a referência que o autor indicou |
| `EditRecording` | Refaz a faixa numa duração (`targetDurationMs`, até 5 minutos), com `requiredRegionsAtOffsets` para fixar um trecho da original num segundo da editada |
| `PollEditRecordingJob` | Espera a edição ficar pronta |
| `DownloadRecordingEdit` / `DownloadRecording` | Baixa a faixa editada ou a original |

O mesmo endereço aceita chamadas JSON-RPC diretas com a chave no cabeçalho, o que permite um script de sincronia que edita, mede e pede de novo sem passar pelo agente. Os pontos de API REST comuns recusaram a mesma chave; use o MCP.

Quando `EditRecording` recebe regiões que entram em conflito, devolve vazio em vez de erro. O script precisa tratar isso e tentar com menos regiões.

## whisper.cpp

```
whisper-cli -m ggml-large-v3.bin -l pt -mc 0 -nfa -dtw large.v3 -ojf -f ilha.wav
```

`-mc 0` evita o laço de repetição, `-nfa -dtw` dá tempo por palavra confiável, `-ojf` grava o JSON completo. Rode três processos em paralelo sobre as ilhas.

## ElevenLabs, isolador de voz

`POST https://api.elevenlabs.io/v1/audio-isolation` com o áudio do bruto em pedaços de cerca de 5 minutos cortados em silêncios. Guarde cada resposta em cache e junte num único arquivo com a mesma duração do bruto. Faça isso uma vez: o corte passa a recortar desse arquivo, e mudar o corte não gasta créditos de novo.

## Chaves

Todas as chaves ficam num arquivo `.env` na sua máquina, lidas pelos scripts na hora. Nunca dentro do projeto compartilhado, nunca impressas em saída de comando, nunca em commit.
