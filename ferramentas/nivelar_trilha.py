#!/usr/bin/env python3
"""Abaixa a trilha só onde há fala: durante a fala a música fica no máximo ALVO dB abaixo da voz (só atenua, nunca
sobe), com rampas de cerca de 2 s. Onde não há fala (capas, pausas) ela fica como está.
Uso: python3 nivelar_trilha.py voz.wav trilha.m4a saida.m4a [dB abaixo da voz, padrão 14]
voz.wav: a voz já na linha do tempo final, do começo ao fim do vídeo. Precisa de ffmpeg e numpy."""
import subprocess, sys
import numpy as np

voz_f, mus_f, out_f = sys.argv[1:4]
ALVO = float(sys.argv[4]) if len(sys.argv) > 4 else 14
SR = 48000


def dec(p, ch):
    r = subprocess.run(["ffmpeg", "-v", "error", "-i", p, "-ac", str(ch), "-ar", str(SR), "-f", "f32le", "-"], capture_output=True, check=True)
    return np.frombuffer(r.stdout, dtype=np.float32)


mu = dec(mus_f, 2).reshape(-1, 2).copy()
n = len(mu)
v = dec(voz_f, 1); v = np.pad(v, (0, max(0, n - len(v))))[:n]
W = SR // 2                                              # janelas de 0,5 s
k = n // W
dv = 10 * np.log10((v[:k * W].reshape(k, W) ** 2).mean(1) + 1e-12)
pm = (mu[:k * W].mean(1).reshape(k, W) ** 2).mean(1) + 1e-12
voz = np.array([np.percentile(dv[max(0, i - 3):i + 4], 80) for i in range(k)])      # nível da fala em ~3,5 s
nivel = float(np.median(voz[voz > -30]))
lm = 10 * np.log10(np.array([pm[max(0, i - 2):i + 3].mean() for i in range(k)]))    # música em ~2,5 s
g = np.where(voz > -30, np.minimum(0, nivel - ALVO - lm), 0.0)
g = np.array([g[max(0, i - 2):i + 3].min() for i in range(k)])                      # antecipa a queda
g = np.convolve(np.pad(g, 2, mode="edge"), np.ones(5) / 5, mode="valid")            # rampa suave
mu *= (10 ** (np.interp(np.arange(n) / W, np.arange(k) + 0.5, g) / 20))[:, None].astype(np.float32)
subprocess.run(["ffmpeg", "-nostdin", "-v", "error", "-y", "-f", "f32le", "-ar", str(SR), "-ac", "2", "-i", "-", "-b:a", "192k", out_f],
               input=mu.tobytes(), check=True)
t = lambda i: f"{int(i / 2 // 60)}:{i / 2 % 60:04.1f}"
print(f"voz em {nivel:.1f} dB; música limitada a {ALVO:.0f} dB abaixo. Trechos atenuados em mais de 1,5 dB:")
i = 0
while i < k:
    if g[i] < -1.5:
        j = i
        while j < k and g[j] < -1.5:
            j += 1
        print(f"  {t(i)} a {t(j)}  até {g[i:j].min():.1f} dB")
        i = j
    i += 1
