# Animações: micro-iterações de alta qualidade

A régua é o estilo explicativo de canal de ciência: a animação mostra a ideia que está sendo dita, na hora em que é dita, e nunca fica parada.

## Como organizar

- **Um bloco por trecho** de 30 a 110 s, cada um num arquivo próprio, com uma linha do tempo pausada que o montador controla.
- **Toda marca de tempo aponta para o segundo do bruto** em que a palavra é dita (por exemplo `@L{637.98}`), e o montador converte. Nunca escreva tempos da linha do tempo final dentro de um bloco.
- Um agente por bloco, em paralelo, cada um com um briefing: a transcrição por palavra do trecho com os tempos, os dados reais, a paleta, as funções comuns e o trecho de referência a estudar.
- O agente só testa o próprio bloco (uma ferramenta que monta o bloco isolado e tira quadros nos tempos pedidos). Não roda o montador geral nem o pipeline de corte.

## O padrão aprovado

O trecho que virou régua tinha 12 segundos e isto:

- **Uma ideia por palavra falada.** Cada substantivo ou número dito tem um acontecimento na tela no instante da palavra.
- **Nada parado por mais de 1,5 s.** Se a fala fica 4 s numa ideia, a ideia se constrói em etapas: enche, conta, pulsa, a câmera deriva.
- **Elementos que se transformam**, não que aparecem: barras que escorrem em fitas para dentro de uma linha, pilha graduada que enche bloco a bloco com contador, régua que conta mês a mês, brilho que percorre a linha.
- **Peso nos momentos fortes**: carimbo com um pequeno tranco de tela na palavra exata, com som.
- **Câmera viva**: movimentos intencionais (aproxima no detalhe, recua para o todo, percorre a trave de uma balança) somados a uma deriva lenta contínua.
- **Constrói e limpa**: quando a ideia muda, a anterior sai ou apaga para o fundo. No máximo uma ideia em destaque.

"O conceito é bom mas está simples" ou "está estático" significa: refazer nesse nível, mantendo o conceito.

## Regras de conteúdo

- **Segure no que é dito.** Se a fala é "o ouro tinha caído primeiro", o destaque fica na queda do ouro até a frase acabar. Não avance para o gráfico seguinte.
- **Um conceito por vez.** Se a fala trata da compra de ouro e só depois do preço, mostre só a compra; o gráfico de preço entra quando a fala chega nele.
- **O título na tela não repete a frase falada.** Rótulo curto do assunto, ou nada. Exceções: a pergunta que abre um bloco e as capas de seção.
- **Poucas palavras.** O que não dá para ler no tempo em que fica na tela é pior que nada.
- **Número na tela tem que bater com a fala e com a fonte.** Se ela diz "mais de 320", não escreva "321 t" sem ter conferido. Não invente rótulo com número que você não verificou; na dúvida, rótulo sem número.
- **Notícia é captura real** do site do veículo, nunca cartão tipografado. **Tela de aplicativo é captura real**, nunca recriada.

## Ciclo de micro-iteração

Para cada bloco, em voltas curtas:

1. Liste as palavras-chave do trecho com seus tempos. Cada uma vira um passo.
2. Escreva o passo, monte só o bloco, tire quadros em três pontos por passo: 0,1 s antes da palavra, na palavra, 0,6 s depois.
3. Olhe os quadros: a coisa certa está em destaque? Algo sobrepõe? Sobrou resto do passo anterior? O texto cabe?
4. Corrija e repita só esse passo.
5. Ao fim, tire um quadro a cada 1,5 s do bloco inteiro e procure dois quadros seguidos iguais: é um trecho parado.

Quadro parado não mostra movimento. Diga ao autor quais trechos você só conferiu em quadros.

## Armadilhas técnicas

- **Marca órfã**: quando um take é trocado, as marcas que apontavam para o take antigo ficam fora do corte e os passos disparam amontoados ou fora de ordem. Rode `ferramentas/auditar_cues.py` depois de qualquer troca de take e reaponte.
- **GSAP e `filter`**: animar `filter` com `to` a partir de nenhum filtro começa em `brightness(0)`, tela preta. Use `fromTo` com o valor inicial explícito.
- **`fromTo` no meio da linha do tempo** aplica o estado inicial no carregamento. Use `immediateRender: false`.
- **Dois tweens na mesma propriedade** se sobrepondo dão salto. Encurte um ou use `overwrite: "auto"`.
- **Tudo determinístico**: aleatório só com semente fixa, para o render repetir o preview.

## Som das animações

Efeitos discretos, ancorados também no tempo do bruto: clique em contagem, carimbo, sopro em transição, um som que represente a ação (queda, gota, porta). Bem abaixo da voz. Quando a tela mostra uma queda e não há som, o autor sente falta.
