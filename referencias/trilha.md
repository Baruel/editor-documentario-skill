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

## 8. Créditos

Guarde num arquivo a lista de faixas, artistas e identificadores na biblioteca. É o que entra na descrição do vídeo e o que prova a licença.
