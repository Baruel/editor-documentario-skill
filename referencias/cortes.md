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

## 6b. Micro cortes de ritmo, e animação por cima

Preferência do autor, pedida em quatro rodadas seguidas num vídeo curto e depois dita como regra: **onde a fala depende de muitos cortes, a tela pode ser animação, e os micro cortes entram para resolver o problema e garantir fluidez e velocidade narrativa.**

O que é um micro corte: tirar a pausa que sobra dentro de uma frase ou entre uma fala e a seguinte, sem tirar palavra. Serve para a fala que saiu hesitante, com respiros de quem lê ou pensa.

Como fazer:

1. **Meça antes de cortar.** Envelope do áudio tratado em janelas de 20 ms; liste todo silêncio (abaixo de cerca de -45 dB) de 0,08 s ou mais dentro de cada trecho, com início, fim e duração. O autor aponta o lugar por segundo do preview ("entre 12 e 17 segundos"); converta para o tempo normal e para o segundo do bruto antes de procurar.
2. **O que cortar.** Pausa de 0,15 s ou mais dentro da frase cai para 0,06 a 0,10 s. Nas bordas, cada fala entra cerca de 0,06 s antes da primeira palavra e sai 0,06 s depois da última. Em geral o silêncio maior está nas bordas (até 0,4 s de espera antes de cada fala), não dentro da frase.
3. **O que não cortar.** Pausa dramática (antes de "uma a uma", antes da resposta a uma pergunta) e pausa que a animação precisa (a revelação segurando na tela). Deixe-as de propósito e diga ao autor quais ficaram e por quê. Não crie pedaços menores que uns 6 quadros: tirar a pausa de 0,1 s depois de uma palavra de uma sílaba deixa um trecho de 3 ou 4 quadros, que aparece como tremor.
4. **Se a palavra é o problema, corte a palavra.** Quando o autor diz que uma palavra está "muito marcada" e supõe um silêncio longo, meça: muitas vezes o silêncio é curto e o peso vem da palavra arrastada. Se a frase continua correta sem ela, tire a palavra inteira.
5. **Som.** Cada emenda cai em silêncio, com fade de 12 ms dos dois lados. Depois, meça o salto entre amostras vizinhas em cada emenda (não pode haver estalo) e liste as pausas que restaram, para confirmar que só sobraram as decididas.
6. **Imagem: é aqui que entra a animação.** Cada micro corte com a pessoa em quadro é um pulo de 3 a 10 quadros. Um ou dois passam; quatro numa frase trepidam. Então:
   - trecho que precisa de muitos micro cortes vai **com animação em tela cheia por cima** (ver `animacoes.md`): aí o corte é só de som e não aparece. As marcas da animação ficam presas ao segundo do bruto de cada palavra, então acompanham o corte sozinhas;
   - se a pessoa precisa ficar em quadro, mantenha **o mesmo enquadramento** ao longo da frase (não alterne aberto e fechado a cada micro corte, senão pisca zoom a cada meio segundo) e confira o primeiro quadro depois de cada emenda: olhos abertos, na câmera;
   - numa emenda única e maior (uma palavra retirada), feche a câmera uns 7% exatamente na emenda e segure até o fim do take.
7. **Depois.** Um micro corte muda a duração de tudo que vem depois: recalcule as janelas das animações, confira marcas órfãs (um efeito sonoro ancorado dentro da pausa que saiu), refaça a trilha (as viradas são achadas pela palavra, não por tempo fixo) e confira que imagem e som do arquivo cortado têm a mesma duração.

Ao entregar, dê a tabela "onde, antes, agora" de cada pausa, o quanto o trecho encurtou e o que o autor deve ouvir: se o ritmo melhorou ou se ficou apertado demais. Cada pausa é um número; ele pode pedir de volta.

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
