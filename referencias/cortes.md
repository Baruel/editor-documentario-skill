# Cortes: do bruto à fala limpa

O objetivo é uma fala contínua, sem repetições, falsos começos nem silêncios estranhos, que pareça dita de uma vez.

## 1. Mapear as ilhas de fala

Uma ilha é um trecho contínuo de voz entre dois silêncios. Ache os silêncios com `ffmpeg -af silencedetect=noise=-35dB:d=0.35` (ajuste ao ruído da sala) e guarde a lista de ilhas com início e fim em segundos do bruto.

## 2. Transcrever cada ilha em separado

Não transcreva o arquivo inteiro de uma vez. Em gravações longas o Whisper entra em laço de repetição, esconde falsos começos e erra os tempos por segundos.

- Recorte cada ilha para um wav e transcreva sozinha: `whisper-cli -m large-v3 -mc 0 -nfa -dtw large.v3 ...`
- `-mc 0` desliga o contexto entre trechos, que é a causa do laço.
- `-nfa -dtw` dá tempos confiáveis por palavra. Sem isso, o tempo por palavra desloca nos silêncios.
- Some o início da ilha ao tempo de cada palavra: o resultado é um arquivo de palavras com o segundo exato do bruto.

## 3. Marcar os takes

Leia as ilhas em ordem. Quem grava costuma repetir a mesma frase várias vezes e tem um marcador de repetição ("de novo", "vou repetir", um estalo). Regras:

- Vale a **última versão dita** de cada frase, salvo se ela estiver pior (cortada, com risada, olhando para fora).
- Monte cada cena só com **ilhas inteiras**. Cortar por faixas de tempo aproximadas deixa falso começo, fala repetida e até conversa de fundo dentro do corte.
- Guarde os takes num arquivo legível: cena, modo (rosto ou só voz) e lista de faixas do bruto. É esse arquivo que você edita nas revisões.

## 4. Engasgos, repetições e falsos começos

Procure em cada emenda, lendo a transcrição por ilha:

| Problema | Como aparece | Correção |
|---|---|---|
| Falso começo | "Ninguém... ninguém sabe" | Começar o trecho na segunda ocorrência |
| Palavra dita duas vezes na emenda | O fim de um take e o começo do outro têm a mesma palavra ("ou seja") | Terminar o primeiro trecho no silêncio antes da palavra, com corte exato |
| Palavra cortada no fim | "crip" em vez de "cripto" | Estender o fim algumas dezenas de milissegundos, até a energia cair |
| Sílaba inicial comida | Palavra dita pausada ("i... mó... vel") | Começar antes da primeira sílaba, não na palavra detectada |
| Muleta e hesitação | "é...", "tipo", estalo de boca | Cortar se houver silêncio dos dois lados; se colada na palavra, deixar |

Todo corte fino é conferido no áudio, não na transcrição: meça o volume (RMS em janelas de 20 ms) em volta do ponto de corte. O corte tem que cair num vale de silêncio. Se a energia não cai, você está cortando dentro de uma palavra.

## 5. Tipos de corte

Tenha três comportamentos e escolha por trecho:

- **Com ajuste automático**: o início e o fim encostam no silêncio mais próximo. Bom para a maioria.
- **Exato**: usa os tempos que você deu, sem ajuste. Para palavra duplicada e fim de palavra estendido.
- **Exato e sem emendar**: além de exato, não cola no trecho anterior mesmo que sejam vizinhos no bruto. Para tirar uma pausa ou um falso começo entre dois trechos contíguos.

Quando dois trechos são fala contínua no bruto, emende no mesmo ponto (o fim de um é o começo do outro), sem repetir nem pular quadro.

## 6. Silêncios

- Pausas longas no meio de um trecho: apare, deixando cerca de 0,25 s de respiro.
- **Antes de confiar numa pausa calculada, meça o volume do trecho no áudio.** Um filtro de pausas baseado em alinhamento de texto já cortou fala de verdade em 13 pontos de um mesmo vídeo.
- Pausa pedida pelo autor ("faltou um respiro antes de 'ou seja'"): insira tempo na linha do tempo, não silêncio digital. Preencha com o som ambiente real da sala, tirado de um trecho silencioso longo do bruto, cruzado 60 ms dos dois lados. Nunca repita um pedaço curto em laço: vira um pulso audível. A pausa vai logo depois da palavra anterior e antes da tomada de ar.

## 7. O quadro em cada corte

O som manda no ponto de corte, mas olhe o quadro:

- Primeiro quadro de qualquer trecho em que a pessoa aparece: **olhos abertos, olhando para a câmera**. Extraia o quadro e veja. Se estiver de olho fechado ou olhando para baixo, corte alguns quadros a mais, mesmo perdendo uma conjunção ("E").
- Fim de take com olhar para o lado: apare ou cubra com animação.
- Dois trechos seguidos em quadro com a pessoa em posição diferente dão um "teleporte". Cubra a emenda com animação, ou comece a animação exatamente ali.

## 8. Quadros exatos, sempre

Cada trecho recortado tem que ter exatamente `duração × fps` quadros, com o primeiro no tempo zero. Do contrário a imagem atrasa em relação à voz um quadro por corte, e ao fim de um ato o lábio está 0,3 s fora.

```
ffmpeg -ss INICIO -i bruto.mov -t DUR \
  -vf "...,fps=30:start_time=0,tpad=stop_mode=clone:stop_duration=0.3" \
  -frames:v N_QUADROS ...
```

Ao juntar os trechos, declare a duração de cada um na lista (`duration`), e depois rode `ferramentas/conferir_sincronia.py`.

## 9. Depois de mudar o corte

Toda mudança de take ou pausa desloca o que vem depois. Ordem fixa:

1. Recortar os trechos (um processo por vez).
2. Conferir sincronia.
3. Reancorar os efeitos sonoros.
4. Remontar a página.
5. Auditar as marcas de animação (`ferramentas/auditar_cues.py`): marca que apontava para um take removido dispara amontoada no corte.
6. Refazer a sincronia da trilha nas faixas afetadas e remixar.
