#!/usr/bin/env python3
"""Confere se imagem e som de cada arquivo têm a mesma duração e se a contagem de quadros bate com a duração.
Uso: python3 conferir_sincronia.py ato-0.mp4 ato-1.mp4 ...
Sai com código 1 se algum arquivo passar de um quadro de diferença."""
import json, subprocess, sys

ruim = False
for f in sys.argv[1:]:
    d = json.loads(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "stream=codec_type,duration,nb_frames,r_frame_rate",
                                   "-of", "json", f], capture_output=True, text=True).stdout)["streams"]
    v = next(s for s in d if s["codec_type"] == "video"); a = next((s for s in d if s["codec_type"] == "audio"), None)
    n, q = map(int, v["r_frame_rate"].split("/")); fps = n / q
    dv, quadros = float(v["duration"]), int(v["nb_frames"])
    da = float(a["duration"]) if a else dv
    dif = dv - da                                    # imagem mais longa que o som = quadros com tempo errado
    furo = dv - quadros / fps                        # duração maior que os quadros = buraco nos tempos
    ok = abs(dif) <= 1 / fps and abs(furo) <= 1 / fps
    ruim |= not ok
    print(f"{'ok  ' if ok else 'ERRO'} {f}: imagem {dv:.3f}s ({quadros} quadros), som {da:.3f}s, diferença {dif * 1000:+.0f} ms, buraco {furo * 1000:+.0f} ms")
sys.exit(1 if ruim else 0)
