# O método: assistir, comentar, corrigir, reassistir

O resultado não vem de uma passada bem feita. Vem de muitas voltas curtas em que o autor assiste ao preview, diz o que está ruim, o agente corrige e pede para ele assistir de novo. O vídeo que originou este método passou por mais de dez rodadas, e quase toda regra das outras páginas nasceu de um comentário do autor numa delas.

O agente não assiste nem ouve. O autor não sabe, de saída, descrever a qualidade que quer, mas reconhece na hora o que está errado. O método junta as duas coisas: **o agente dá ao autor um vídeo para olhar e uma lista do que procurar; o autor devolve minutos e impressões; o agente transforma isso em correções e em regras.**

## O ciclo

1. **Montar e pôr no ar.** Remonte a página e deixe o preview rodando. Diga o endereço.
2. **Entregar um roteiro de revisão.** Não diga só "pode assistir". Diga o que mudou, em que minutos, e o que procurar nesta rodada (veja "Rodadas por camada"). Na primeira vez, entregue também `referencias/guia-de-revisao.md`, que é escrito para o autor.
3. **O autor assiste e comenta.** Minuto e impressão, do jeito que sair. Aceite comentário vago ("3:15 a 3:17 está mal encaixado").
4. **Localizar e entender.** Converta cada minuto para o segundo do bruto, olhe quadros e transcrição em volta, ache a causa. Se o comentário for ambíguo, investigue antes de perguntar; pergunte só o que for gosto.
5. **Corrigir e conferir.** Aplique, rode as conferências da página `conferencias.md` e olhe os quadros do trecho.
6. **Responder ponto a ponto** e **pedir para reassistir**: liste os minutos a rever, já com os tempos novos, porque um corte desloca tudo que vem depois. Diga o que você não conseguiu conferir sozinho ("o 'ou seja' duplo foi corrigido no corte; falta você ouvir").
7. **Repetir** até o autor dizer que aquela camada está boa. Só então passe para a próxima.

Nunca espere "terminar tudo" para mostrar. Mostre cedo, mesmo incompleto, dizendo o que ainda falta.

## Rodadas por camada

Um defeito de corte escondido sob animação e música é difícil de notar e caro de consertar depois. Peça a revisão em camadas, nesta ordem, e diga ao autor no que prestar atenção em cada uma:

| Camada | O que está no preview | O que pedir para ele procurar |
|---|---|---|
| 1. Corte | Só a fala cortada, rosto o tempo todo | Palavras cortadas ou repetidas, frases sem sentido, pausas estranhas, pulos |
| 2. Estrutura | Rosto, animações em rascunho, capas | Onde ele quer aparecer, onde a animação ajuda, ritmo das viradas |
| 3. Animação | Blocos finalizados, com efeitos sonoros | Trechos parados, tela poluída, animação que não mostra o que é dito, quadro vazado |
| 4. Trilha | Tudo, com música | Energia de cada parte, emoção errada, volume contra a voz, viradas fora da fala |
| 5. Imagem | Tudo em qualidade cheia | Cor, nitidez contra o original, lábio em sincronia |
| 6. Arquivo exportado | O render | Tudo de novo, no arquivo final e na tela em que será visto |

A camada 6 não é formalidade: resolução baixa e lábio fora de sincronia só apareceram no arquivo exportado.

Na prática as camadas se misturam e o autor comenta o que vê. Aceite tudo, mas se ele ainda não olhou uma camada, peça explicitamente.

## Ajudar o autor a olhar

Quem nunca revisou vídeo tende a dizer "está bom" cedo demais. Ajude:

- Dê **perguntas específicas** por rodada, tiradas do guia: "entre 5:19 e 5:53, a balança fica parada em algum momento?", "em 3:28 você ouve 'ou seja' duas vezes?".
- Aponte você mesmo os **pontos de risco** que conhece: emendas apertadas, trechos que só conferiu em quadros, números que não verificou, decisões que tomou por ele.
- Peça uma **referência** logo no início: um canal ou vídeo que ele admira e uma música de que gosta. Um exemplo vale mais que adjetivos.
- Sugira **como assistir**: uma vez inteiro sem parar, anotando só os minutos; depois voltar em cada minuto. Uma passada com fone para o som. Uma passada sem som para a imagem.
- Quando ele disser que **gostou** de algo, pergunte se vira padrão e registre o trecho exato.

## Transformar comentário em regra

- Um defeito apontado uma vez: corrija o ponto.
- O mesmo tipo de defeito apontado de novo: corrija a causa no pipeline e procure o defeito no vídeo inteiro, sem esperar ele achar os outros.
- Um trecho aprovado com entusiasmo: vira a régua para todos os trechos parecidos, e você mesmo revisa os outros contra ela.

Mantenha no projeto um arquivo `revisoes.md` com cada rodada: data, o que o autor disse nas palavras dele, o que foi feito, e as regras e padrões que saíram dali. É a memória da expectativa de qualidade daquele autor, e é o que um agente novo lê antes de continuar o trabalho.

## Quando parar

O autor decide. Sinais de que a camada fechou: ele assistiu inteira e só comenta gosto fino, ou diz que está bom depois de ter olhado os pontos de risco que você listou. Render só quando ele pedir, e depois do render o ciclo roda mais uma vez sobre o arquivo.
