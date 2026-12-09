# Qualidade de imagem e de som

## Imagem

**Olhe um quadro do resultado ao lado do mesmo quadro do original antes de entregar.** As três perdas abaixo passaram despercebidas por várias rodadas e apareceram só no primeiro render.

1. **Cópias leves de preview.** É comum montar com cópias pequenas (960×540) para o preview ficar fluido. Se o render sair apontando para elas, "alta qualidade" e "Full HD" na exportação só ampliam a imagem pequena. Deixe o caminho de qualidade cheia como padrão e as cópias leves como opção explícita. Antes de render, confira na página para quais arquivos os vídeos apontam.
2. **Conversão de HDR.** Celulares gravam em HDR (HLG ou Dolby Vision, 10 bits, BT.2020). Há duas conversões comuns para SDR, e elas dão imagens bem diferentes:
   - mapeamento de tons (por exemplo `tonemap=hable`): mais escuro e contido, pode deixar a pele apagada e suja;
   - só converter as cores primárias e manter a curva (`zscale=p=bt709:t=bt709:m=bt709:tin=bt709`): igual ao que o player mostra ao abrir o original, mais claro, saturado e quente.
   Nenhuma é "a certa". Mostre as duas ao autor.
3. **Gerações de compressão.** Cada passo que recodifica perde. Recorte do bruto uma vez em qualidade alta (x264 com crf de 14 a 16), aplique a cor no mesmo passo ou numa única passada extra, e junte os trechos copiando a imagem, sem recodificar.

### Cor é escolha do autor

- Nunca aplique uma correção de cor no vídeo inteiro sem aprovação. Monte uma prancha com 4 a 6 opções **sobre o mesmo quadro**, cada uma com uma letra, mais um recorte do rosto de perto (`ferramentas/opcoes_de_cor.sh`). Inclua sempre o original e a versão atual.
- Erros que já aconteceram: esfriar demais para tirar o amarelo da parede e deixar a pele branca; baixar a saturação das altas luzes e acinzentar o rosto. Corrija ambiente e pele separadamente (faixas de matiz), e olhe a pele de perto.
- Cenário com plantas: o verde costuma estourar. Reduza verdes e amarelos à parte.
- Para copiar o "clima" de uma versão sem os defeitos dela, copie só a curva de luz (casando o histograma de luminância) e controle a cor por fora.
- Guarde cada conjunto de ajustes num arquivo versionado. O autor volta atrás ("as cores anteriores eram melhores").

### Cache

Cor e recorte são caros. Guarde cada trecho recortado com um nome que contenha início e duração, e os trechos com cor numa pasta com a assinatura da cor. Assim mexer no corte leva segundos, e só trocar a cor refaz a cor. Não refaça cor nem tratamento de áudio a cada edição.

## Som da voz

- Trate a voz **uma vez, no bruto inteiro** (redução de ruído ou isolamento), e recorte desse arquivo tratado nos mesmos tempos do vídeo. Confira com correlação cruzada que o áudio tratado não ficou deslocado em relação ao original (desvio de poucos milissegundos).
- Fade de 12 ms em cada ponta de cada trecho, para não estalar.
- Um ganho só para o vídeo inteiro, medido na soma dos trechos, mais compressão leve e limitador. Não normalize trecho por trecho.
- Voz em torno de −16 LUFS para YouTube.

## Volume do arquivo exportado

**O volume do preview não garante o volume do mp4. Meça o arquivo exportado.** Num vertical de 104 s, o master estava a −14,0 LUFS e os dois primeiros exports saíram a −20,6 e −21,1 LUFS, com o som 21 ms adiantado, sem nenhum aviso na tela.

- **Causa.** O exportador do HyperFrames (visto na 0.8.149, no Studio e na linha de comando) confere o pico real do áudio final e, se passar de −1 dBTP, **abaixa a faixa inteira**. Quando o som da página é um master em AAC (`.m4a`), ele mesmo cria um pico falso nos primeiros milissegundos ao decodificar (pior quando há um impacto no primeiro quadro) e abaixa tudo por causa dele. O abaixamento fica registrado em `renders/<nome>.meta.json`, campo `audioLoweredDb`.
- **Correção.** Entregue o master à página em **WAV** (24 bits, 48 kHz), não em m4a. Com o mesmo som em WAV, o mp4 saiu a −14,0 LUFS, −1,1 dBTP e 0 ms de deslocamento. O montador pode converter o m4a medido para WAV e referenciar o WAV.
- **Alvo.** Vertical para rede social: −14 LUFS integrado, teto −1 dBTP, em um arquivo único masterizado (voz, efeitos e trilha, com limitador), vídeos mudos na página.
- **Conferência depois de cada export** (segundos):
  - `ffmpeg -hide_banner -nostats -i arquivo.mp4 -map 0:a:0 -af ebur128=peak=true -f null -` e leia `I:` e `Peak:`;
  - abra o `.meta.json` do export: se houver `audioLoweredDb`, o volume caiu esse tanto;
  - correlação cruzada de um trecho de fala do mp4 contra o master: ganho perto de 0 dB e deslocamento perto de 0 ms.
- **Teste sem render completo.** Uma composição mínima (180×320, um `div` e só o `<audio>` do master, com a duração exata do vídeo) passa pelo mesmo exportador em menos de 20 s. Use para validar o som antes de pedir ao autor um export de vários minutos.
- **Não confie em simulação por recompressão.** Recomprimir o master com `ffmpeg` a 192 kbps não reproduz o problema; só o exportador de verdade reproduz.

## Sincronia labial

A voz é recortada com precisão de amostra; a imagem, de quadro. Se um trecho de imagem perde um quadro, tudo depois dele atrasa. Garanta a contagem exata de quadros em cada trecho (veja `cortes.md`, item 8) e rode `ferramentas/conferir_sincronia.py` depois de cada recorte: imagem e som de cada arquivo têm que ter a mesma duração, com diferença de no máximo um quadro.

## Versão leve para mensageiro

Para compartilhar por WhatsApp: 720p, x264 `-preset slow -crf 26 -maxrate 900k -bufsize 1800k`, áudio AAC 112 kbps, `-movflags +faststart`. Um vídeo de 16 minutos fica perto de 90 MB.
