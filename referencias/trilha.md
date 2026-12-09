# Trilha sonora: escolher e encaixar

A trilha é de artistas, de uma biblioteca licenciada. Não gere música localmente para um documentário. O trabalho tem três partes: escolher, encaixar na fala e nivelar.

## 1. Entender o vídeo antes de procurar

Divida o vídeo em momentos narrativos (abertura, promessa, aviso, explicação, virada, pressão, fecho) e escreva para cada um:

- a função (criar urgência, sustentar explicação, marcar virada, fechar);
- a emoção certa e a **errada**. Exemplo real: um vídeo de alerta econômico pede sombrio, inquieto, suspense. Faixas épicas dão "sensação de superação" e foram reprovadas;
- o início, o fim e as 2 ou 3 palavras em que a música deve mudar.

Regras de estrutura que saíram das revisões:

- **A abertura precisa de urgência.** A primeira faixa escolhida foi reprovada como "muito low energy". Pulso presente desde o primeiro segundo.
- **Música em todas as partes.** Silêncio só de propósito, antes de uma frase pesada. Nos trechos longos de explicação, bases neutras (textura, pulso), não temas.
- **Uma obra só.** Prefira um único artista ou álbum, ou faixas de mesma instrumentação. Nove faixas de um mesmo compositor soam como uma trilha; nove de artistas diferentes soam como uma playlist.

## 2. Buscar

- Peça ao autor **uma faixa de referência** que ele goste e parta dela: busque por semelhança àquela faixa e pelo catálogo do mesmo artista.
- Busque por humor e uso, não por gênero: "tense", "suspense", "restless", "dark", "investigative", "documentary".
- Descarte pelas etiquetas: "epic", "heroic", "hopeful", "inspirational", "majestic" raramente servem para um vídeo de análise.
- Baixe as prévias e analise antes de mostrar.

## 3. Análise auditiva por código

Você não ouve, então meça. Para cada candidata (numpy basta):

- **Tom**: cromagrama médio comparado com os perfis de Krumhansl, para saber tom e modo.
- **Curva de energia**: RMS em janelas de 0,5 s. Mostra onde a faixa sobe, onde tem degraus e onde termina de verdade.
- **Subidas**: os maiores degraus da curva. São os pontos que você vai alinhar com a fala.
- **Golpe final**: o último instante em energia cheia antes da cauda.
- **Faixa de frequências**: quanto da energia está abaixo de 200 Hz. Faixa que vive no subgrave some em alto-falante de celular.

Use a análise para montar a sequência: faixas vizinhas em tons compatíveis (mesmo tom, relativo, ou quinta), energia que cresce ao longo de cada parte e cai na parte seguinte. Onde dois tons não combinam, não cruze as faixas: termine uma, deixe o silêncio ou a capa, e comece a outra.

## 4. Mostrar opções ao autor

Não escolha por ele. Monte as candidatas já **mixadas por baixo da voz real**, no trecho real, e diga onde ouvir. Ele decide de ouvido. Tenha paciência com a troca: a primeira trilha inteira foi trocada, e a segunda também.

## 5. Encaixar na fala, palavra por palavra

É trabalho intenso e vale o custo. Para cada faixa:

1. **Edite a duração na biblioteca**, não com corte seu. Serviços com edição por API refazem o arranjo na duração pedida mantendo começo, desenvolvimento e final. Peça a duração exata do momento narrativo.
2. **Fixe as regiões**: indique que tal trecho da faixa original (a subida) caia em tal segundo da faixa editada, que é o segundo da palavra. Se várias regiões entrarem em conflito, a edição falha; tente com menos regiões, da mais importante para a menos.
3. **Corrija o golpe final**: meça onde o último acorde cheio caiu na faixa editada e compare com a palavra alvo. Ajuste a duração pedida pela diferença e peça de novo, até ficar dentro de 0,3 s.
4. **Corte a cauda** cerca de 2,5 s depois do golpe final, com fade, para a reverberação não soar por cima da faixa seguinte em outro tom.
5. Guarde tudo num arquivo de marcas: faixa, início na linha do tempo, palavra alvo, onde o golpe caiu de verdade, ganho.

Pontos de sincronia que funcionam:

- o golpe final de uma faixa na última palavra antes de uma capa de seção;
- a subida na palavra que revela o assunto ("China");
- a entrada de uma faixa nova na primeira palavra de um assunto novo;
- silêncio de 1 a 2 s antes da frase mais importante.

Como as marcas estão em tempo da linha do tempo, **qualquer mudança de corte ou pausa obriga a refazer a sincronia das faixas depois daquele ponto**.

## 6. Transições entre faixas

- Com tons compatíveis: cruzar de 1 a 1,5 s.
- Com tons diferentes: fim de uma, pequena pausa (a capa), entrada da outra com fade curto de 0,3 a 0,4 s.
- Nunca cortar seco, nunca entrar do nada no meio de uma frase.

## 7. Nivelar contra a voz

- Normalize cada faixa para o mesmo volume percebido antes de mixar, com um ganho individual por faixa (a abertura um pouco acima, as bases um pouco abaixo).
- **Meça a diferença para a voz trecho a trecho**, não só a média. Num vídeo de 16 minutos com média boa, cinco trechos estavam só 8 dB abaixo da voz e o autor ouviu.
- Ponto de partida que foi aprovado: enquanto há fala, a música fica no máximo de 12 a 14 dB abaixo da voz; nas capas e pausas, volume cheio. `ferramentas/nivelar_trilha.py` faz isso com rampas de cerca de 2 s e lista os trechos que atenuou.
- Faixa melódica ou orquestral precisa ficar bem mais baixa (20 dB ou mais) ou ser trocada: se dá para assobiar, compete com a voz.

## 8. Equalizar a trilha para celular

Boa parte do público ouve no alto-falante do celular, que não reproduz quase nada abaixo de 300 Hz. Trilha cinematográfica costuma viver no grave: numa das trilhas usadas, **metade da energia estava abaixo de 80 Hz**. Duas consequências:

- no celular a trilha some, mesmo estando no volume certo no fone;
- o nivelamento contra a voz, medido na trilha inteira, é enganado pelo subgrave: a música fica 14 dB abaixo da voz no medidor e 18 dB ou mais no celular.

Como tratar, só na trilha, nunca na voz, e **antes** do nivelamento:

1. **Meça por faixas** antes de mexer: quanto da energia está abaixo de 80 Hz, entre 80 e 160, entre 160 e 320, e acima de 300 Hz.
2. **Não aumente o subgrave.** O celular não toca e o fone embola.
3. **Gere harmônicos do grave** nas faixas que o celular toca: separe o que está abaixo de 120 a 160 Hz, sature de leve (tangente hiperbólica), filtre o resultado para 170 a 600 Hz e para 300 a 900 Hz, e some de volta em nível baixo. O ouvido reconstrói a nota grave a partir dos harmônicos.
4. **Realces largos e leves**: +3 dB em 500 Hz e uma inclinação de +2 dB acima de 300 Hz. Um realce em 220 Hz ajuda notebook e TV, mas sozinho quase não muda nada no celular (medido: +2,8 dB na faixa de 160 a 320 Hz deu +0,9 dB acima de 200 Hz e zero acima de 300 Hz).
5. **Confira os dois públicos**: o nível só da faixa do celular (acima de 300 Hz) deve subir de 2 a 3 dB; o nível da trilha inteira, como se ouve no fone, quase nada (no caso real, +0,3 dB durante a fala). O pico não pode subir de forma relevante.

`ferramentas/reforco_celular.sh` aplica essa receita e imprime as duas medidas.

Cuidados:

- Onde não há fala (capas, pausas), não há limite contra a voz e o reforço aparece inteiro também no fone (cerca de +2 dB). Avise o autor.
- É mudança de timbre, portanto é gosto. **Gere um áudio de teste antes de aplicar no vídeo**: o mesmo trecho com a voz, primeiro como está e depois com o reforço, e um trecho só de trilha. Peça para ouvir no alto-falante do celular e no fone. Só aplique com o sim dele.
- Se o autor pedir "mais grave no celular" depois disso, o próximo passo não é mais realce: é medir e nivelar a trilha contra a voz usando só a faixa acima de 300 Hz.

## 9. Vídeo curto vertical (Reels, Shorts, anúncio): som de abertura

Vídeo curto vertical começa, quase sempre, com um som de impacto no primeiro quadro. Quem rola o feed decide em menos de um segundo, e um ataque sonoro junto com a primeira imagem segura a atenção. A exceção é o vídeo que abre de propósito em silêncio ou em tom íntimo; na dúvida, ponha o som e pergunte ao autor.

- **No quadro zero**, não depois da primeira palavra.
- **Precisa soar no celular.** Batida grave pura some no alto-falante: duas batidas de biblioteca testadas tinham 40 a 50 dB a menos acima de 300 Hz do que no total. Meça cada candidata nessa faixa e prefira som com corpo metálico ou estalo (bigorna, pancada, vidro). Entre quatro impactos medidos, o escolhido foi o de ataque imediato e maior energia acima de 300 Hz.
- **Curto.** Apare em 1,5 a 2 s com fade longo a partir de 0,25 s, para a cauda não cobrir a primeira frase.
- **Nível:** nos primeiros 0,3 s, no volume da voz; depois, pelo menos 15 dB abaixo dela. Se a fala começa antes de 0,3 s, confira com o autor se a batida atropela a primeira palavra.
- **De biblioteca licenciada**, com crédito, como a trilha. A trilha entra junto, por baixo.
- É gosto: diga ao autor qual som escolheu e por quê, e troque se ele pedir.

## 10. Créditos

Guarde num arquivo a lista de faixas, artistas e identificadores na biblioteca. É o que entra na descrição do vídeo e o que prova a licença.
