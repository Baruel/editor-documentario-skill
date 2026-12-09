---
name: editor-documentario
description: Edita vídeo falado para a câmera (documentário de YouTube, VSL, anúncio) a partir do bruto, no estilo explicativo com animação em tela cheia. Use quando o pedido for cortar uma gravação, tirar engasgos e repetições, suavizar transições, criar animações sincronizadas com a fala, escolher trilha sonora cinematográfica de artistas e encaixar a trilha na narração, ou revisar um vídeo já montado.
---

# Editor de documentário

Método para transformar uma gravação bruta de uma pessoa falando para a câmera em um vídeo explicativo: corte limpo, animações que acompanham a fala palavra por palavra e trilha de artistas casada com a narrativa. Nasceu da edição de um documentário de 16 minutos, em muitas rodadas de revisão com o autor. Cada regra abaixo existe porque a versão sem ela foi reprovada.

Foi feito com Claude Code, HyperFrames (HTML + GSAP), ffmpeg, whisper.cpp, Python com numpy, a biblioteca da Epidemic Sound pelo servidor MCP dela e o isolador de voz da ElevenLabs. `referencias/pilha.md` explica cada ferramenta, os comandos e como registrar o MCP da trilha. Dá para trocar qualquer uma por equivalente.

## O método, antes de tudo

Este trabalho é iterativo e depende de quem assiste. Você monta, o autor assiste ao preview e comenta o que está ruim, você corrige e **pede para ele assistir de novo**, quantas vezes for preciso. A expectativa de qualidade do autor é difícil de pôr em palavras; ela aparece nos comentários dele, rodada após rodada.

- Leia `referencias/metodo.md` antes de começar: o ciclo, as rodadas por camada e como transformar comentário em regra.
- Na primeira entrega, passe ao autor `referencias/guia-de-revisao.md`: a lista de problemas a procurar e como comentar.
- Em toda entrega, diga o que mudou, quais minutos ele deve olhar e o que procurar neles.
- Guarde cada rodada no `revisoes.md` do projeto.

## Princípios

1. **O ouvido e o olho do autor decidem.** Você mede e confere em quadros parados, mas não assiste nem ouve. Diga isso em toda entrega e nunca escreva "ficou bom".
2. **Tudo ancorado no tempo do bruto.** Cortes, animações, efeitos e trilha guardam o segundo da gravação original, e uma função converte para a linha do tempo. Assim um corte novo não desmonta o resto.
3. **Ou a pessoa, ou a animação.** Em tela cheia, um ou outro. Texto e ilustração por cima do rosto competem com ele.
4. **Uma ideia por vez na tela**, a que está sendo dita agora. A animação segura no que foi dito e não corre para o próximo assunto.
5. **Opções antes de aplicar em tudo.** Cor, trilha e enquadramento são gosto: mostre de 3 a 6 opções sobre o mesmo quadro ou trecho e aplique só a escolhida.
6. **Versão nova é arquivo novo.** Congele o que foi entregue antes de mexer.
7. **Render só quando pedirem.** Entre revisões, remonte e deixe o preview no ar. Depois de cada export, meça o volume do mp4 (`referencias/qualidade.md`, "Volume do arquivo exportado").

## Preparo, conforme o uso

Não instale tudo no começo. **Antes de entrar em cada etapa, rode o verificador só daquela etapa** e resolva o que faltar:

```
ferramentas/preparar.sh corte       # ffmpeg, Python, numpy, whisper.cpp e o modelo
ferramentas/preparar.sh animacao    # Node.js e HyperFrames
ferramentas/preparar.sh trilha      # chave e servidor MCP da Epidemic Sound
ferramentas/preparar.sh voz         # chave da ElevenLabs (opcional)
```

O caminho é relativo à pasta desta skill. O verificador só confere e diz como resolver; quem instala é você, assim:

- **Pacotes e downloads** (ffmpeg, numpy, Node, whisper.cpp, o modelo de 3 GB): mostre ao usuário o comando sugerido, peça um sim e então execute. Comando com `sudo` o usuário roda ele mesmo (no Claude Code, digitando `! comando`).
- **Chaves de API**: nunca peça a chave no chat e nunca a digite você. Diga onde criar a chave e peça que o usuário a grave em `~/.config/editor-documentario/.env` (`EPIDEMIC_API_KEY=...`, `ELEVENLABS_API_KEY=...`). Depois rode o verificador de novo. Nunca imprima o conteúdo desse arquivo.
- **Servidor MCP da trilha**: com a chave gravada, peça um sim e registre com o comando que o verificador mostra, carregando a chave do `.env` na mesma linha, sem exibi-la. O servidor só aparece numa sessão nova; avise o usuário para reiniciar.
- **O que for opcional e faltar**: siga sem. Sem a chave da ElevenLabs, use a voz do bruto com filtro passa-alta e compressão leve. Sem conta na Epidemic Sound, pare na etapa da trilha e pergunte qual biblioteca o usuário tem.

Rode o verificador de novo depois de cada instalação e só entre na etapa quando ele disser "Tudo pronto".

## Fluxo

| Etapa | O que fazer | Referência |
|---|---|---|
| 1. Ler o bruto | Achar as ilhas de fala, transcrever cada uma, marcar takes | `referencias/cortes.md` |
| 2. Cortar | Montar cada cena com ilhas inteiras, na última versão dita | `referencias/cortes.md` |
| 2b. Ritmo | Micro cortes nas pausas; onde são muitos, animação por cima | `referencias/cortes.md` (6b) |
| 3. Imagem e som base | Converter cor, tratar a voz uma vez, guardar em cache | `referencias/qualidade.md` |
| 4. Estrutura | Decidir onde é rosto, onde é animação, onde entram capas | `referencias/transicoes.md` |
| 5. Animar | Um bloco por trecho, sincronizado por palavra | `referencias/animacoes.md` |
| 6. Trilha | Escolher, editar na duração, casar viradas com a fala, nivelar; em vídeo curto vertical, som de impacto no primeiro quadro | `referencias/trilha.md` |
| 7. Conferir | Rodar as conferências antes de cada entrega | `referencias/conferencias.md` |
| 8. Revisar | Ciclo assistir, comentar, corrigir, reassistir, até o autor aprovar | `referencias/metodo.md`, `referencias/revisao.md` |

Leia a referência da etapa antes de começar a etapa. Antes de qualquer entrega, rode `referencias/conferencias.md` inteira.

## Ferramentas incluídas

- `ferramentas/preparar.sh`: confere as ferramentas de uma etapa e diz como instalar o que falta.
- `ferramentas/conferir_sincronia.py`: confere se imagem e som de cada arquivo cortado têm a mesma duração e a contagem de quadros certa.
- `ferramentas/auditar_cues.py`: acha marcas de animação que apontam para um trecho do bruto que saiu do corte.
- `ferramentas/nivelar_trilha.py`: abaixa a trilha só onde há fala, até um limite em dB abaixo da voz.
- `ferramentas/reforco_celular.sh`: reforço conservador da trilha para alto-falante de celular, com medição antes e depois.
- `ferramentas/opcoes_de_cor.sh`: monta uma prancha com várias opções de cor sobre o mesmo quadro.

## Como entregar cada rodada

- Uma tabela com cada ponto pedido e o estado: feito, feito de outro jeito (e por quê), não feito.
- O que você conferiu e como (quadros, medições), e o que não conferiu.
- As decisões que dependem do autor, com sua recomendação.
- **Os minutos que ele deve reassistir**, com os tempos novos, e o que procurar em cada um.
- Caminhos completos dos arquivos.
