#!/usr/bin/env python3
"""Acha marcas de animação que apontam para um trecho do bruto que não está mais no corte.
Uso: python3 auditar_cues.py segmentos.json pasta_dos_blocos [regex]
segmentos.json: lista de {"src": início no bruto em s, "dur": duração em s}.
regex padrão: @L\\{([0-9.]+)\\}  (o primeiro grupo é o segundo do bruto)."""
import glob, json, os, re, sys

segs = json.load(open(sys.argv[1]))
rx = re.compile(sys.argv[3] if len(sys.argv) > 3 else r"@L\{([0-9.]+)\}")
dentro = lambda t: any(s["src"] - 0.05 <= t <= s["src"] + s["dur"] + 0.05 for s in segs)
total = 0
for f in sorted(glob.glob(os.path.join(sys.argv[2], "*.html"))):
    fora = sorted({float(m) for m in rx.findall(open(f).read()) if not dentro(float(m))})
    if fora:
        total += len(fora)
        print(f"{os.path.basename(f)}: {len(fora)} marca(s) fora do corte: {', '.join(f'{t:.2f}' for t in fora)}")
print("nenhuma marca órfã" if not total else f"{total} marca(s) para reapontar")
sys.exit(1 if total else 0)
