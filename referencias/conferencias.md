# Conferências antes de cada entrega

Rode todas. Cada uma existe porque o defeito chegou ao autor pelo menos uma vez.

## Corte

- [ ] Nenhuma palavra duplicada nas emendas (ler a transcrição por ilha em volta de cada emenda).
- [ ] Nenhuma palavra cortada: energia do áudio cai a silêncio em cada ponto de corte.
- [ ] Nenhuma pausa calculada cortou fala: medir o volume dos trechos removidos.
- [ ] Primeiro quadro de cada trecho com rosto: olhos abertos, olhando para a câmera.

## Sincronia e imagem

- [ ] `ferramentas/conferir_sincronia.py` sem diferenças.
- [ ] A página aponta para os arquivos em qualidade cheia.
- [ ] Um quadro do resultado comparado lado a lado com o mesmo quadro do bruto.

## Transições

- [ ] Quadro 2 quadros antes e 2 depois de cada borda entre rosto e animação: sem take errado, sem tela preta.
- [ ] Depois de cada capa, a pessoa já está em quadro antes de falar.

## Animações

- [ ] `ferramentas/auditar_cues.py` sem marcas órfãs.
- [ ] Verificador do montador sem erros.
- [ ] Um quadro a cada 1,5 s de cada bloco refeito: sem trecho parado, sem sobreposição de texto.
- [ ] Todo número na tela bate com a fala e com a fonte.
- [ ] Nenhum título repete a frase falada.

## Trilha

- [ ] Golpe final de cada faixa a menos de 0,3 s da palavra alvo.
- [ ] Diferença voz e música medida trecho a trecho, sem trecho com menos de 12 dB durante fala.
- [ ] Música presente em todas as partes, salvo silêncios decididos.
- [ ] Nível da trilha medido também só acima de 300 Hz (o que o celular toca).
- [ ] Vídeo curto vertical: som de impacto no primeiro quadro, audível acima de 300 Hz, salvo abertura silenciosa decidida.

## Depois de exportar

- Meça o volume e o pico do mp4 e olhe `audioLoweredDb` no `.meta.json` do export (veja `qualidade.md`, "Volume do arquivo exportado"). Master de áudio na página sempre em WAV.

## Ao relatar

Diga o que foi conferido em quadros e medições e o que só o autor pode julgar assistindo e ouvindo. Não renderize sem pedido.
