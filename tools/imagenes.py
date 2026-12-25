#!/usr/bin/env python3
"""Las imagenes fijas. Los dibujos y los mapas salen de los ficheros del disco (tools/formatos.py); las pantallas, de nuestro lienzo
(tools/pintor.py), que en cada una se compara con el juego ejecutado.

    imagenes.py CARPETA [dibujos] [mapas] [pantallas]
"""
import os
import sys

from PIL import Image, ImageDraw

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import formatos as F  # noqa: E402
import pintor  # noqa: E402
import textos  # noqa: E402

PLANA = [v for c in pintor.PALETA for v in c]


def imagen(an, al, p, k=1):
    """Los puntos de SCREEN 7 son el doble de altos que de anchos."""
    im = Image.new("P", (an, al))
    im.putpalette(PLANA)
    im.putdata(p)
    return im.resize((an * k, al * k * 2), 0)


def dibujos():
    r = {"titulo_1": imagen(*F.dibujo("TITLE-1")), "titulo_2": imagen(*F.dibujo("TITLE-2")), "rotulo": imagen(*F.dibujo("LOGO.DAT"), 2)}
    ts = Image.new("RGB", (5 * 16 * 6 + 4 * 12, 12 * 12), (90, 90, 90))
    for t in F.TERRENOS:
        im = imagen(16, 12, F.terreno(t), 6)
        r["terreno_%d_%s" % (t, F.TERRENOS[t][0])] = im
        ts.paste(im.convert("RGB"), ((t - 1) * 108, 0))
    r["terrenos"] = ts
    b = D.lee("TITLE.PIC")[7:]                                         # el resto: BSAVE de la pantalla, cortado
    p = bytearray()
    for x in b:
        p += bytes((x >> 4, x & 15))
    r["resto_title_pic"] = imagen(512, len(p) // 512, bytes(p[:len(p) // 512 * 512]))
    return r


CONCENTRADOS = [31, 34, 32, 34, 33, 34, 31, 35, 32, 35, 33, 35, 32, 36, 33, 36, 34, 34, 35, 34, 35, 35, 36, 36]        # INI, linea 60668


def marcado(n):
    """El mapa con el cuartel enemigo, el recuadro del despliegue concentrado y las filas desde las que se entra (25 y 31): las marcas son nuestras."""
    im = imagen(*F.mapa_grande(F.mapa(n))).convert("RGB")
    d = ImageDraw.Draw(im)
    _, x, y = textos.maptitle()[1][n - 1]

    def caja(x, y, z, w, c):
        q = ((x - 1) * 16, (y - 1) * 24, z * 16 - 1, w * 24 - 1)
        for k in range(3):
            d.rectangle((q[0] - k, q[1] - k, q[2] + k, q[3] + k), outline=c)
    caja(x, y, x, y, (255, 0, 0))
    caja(31, 34, 36, 36, (255, 255, 255))
    for fila, c in ((25, (255, 255, 0)), (31, (255, 160, 0))):
        for k in range(0, im.width, 16):
            d.rectangle((k, (fila - 1) * 24 - 1, k + 7, (fila - 1) * 24 + 1), fill=c)
    return im


def mapas():
    r = {}
    for n in F.MAPAS:
        r["mapa_%d" % n] = imagen(*F.mapa_grande(F.mapa(n)))
        r["mapa_%d_marcado" % n] = marcado(n)
        r["plano_%d" % n] = imagen(*F.dibujo("MAP%d.MAP" % n), 2)
    h = Image.new("RGB", (4 * 242 + 3 * 8, 2 * 336 + 8), (90, 90, 90))
    for n in F.MAPAS:
        h.paste(r["plano_%d" % n].convert("RGB"), ((n - 1) % 4 * 250, (n - 1) // 4 * 344))
    r["planos"] = h
    return r


def pantallas():
    import escenas
    return escenas.pantallas()


def main():
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    for f in (dibujos, mapas, pantallas):
        if not sys.argv[2:] or f.__name__ in sys.argv[2:]:
            r = f()
            for n, im in r.items():
                im.save(os.path.join(c, n + ".png"), optimize=True)
            print("  %s: %d imagenes" % (f.__name__, len(r)), flush=True)


if __name__ == "__main__":
    main()
