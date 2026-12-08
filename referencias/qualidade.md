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

## Sincronia labial

A voz é recortada com precisão de amostra; a imagem, de quadro. Se um trecho de imagem perde um quadro, tudo depois dele atrasa. Garanta a contagem exata de quadros em cada trecho (veja `cortes.md`, item 8) e rode `ferramentas/conferir_sincronia.py` depois de cada recorte: imagem e som de cada arquivo têm que ter a mesma duração, com diferença de no máximo um quadro.

## Versão leve para mensageiro

Para compartilhar por WhatsApp: 720p, x264 `-preset slow -crf 26 -maxrate 900k -bufsize 1800k`, áudio AAC 112 kbps, `-movflags +faststart`. Um vídeo de 16 minutos fica perto de 90 MB.
