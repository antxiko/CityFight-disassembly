#!/usr/bin/env python3
"""Todos los textos del juego, como salen en la pantalla: los de los programas y los nombres de los mapas (MAPTITLE).

En el disco van en katakana de media anchura con el dakuten suelto; aqui se junta con su letra. El texto se escribe tal cual, sin rutina propia.

    textos.py                 los imprime todos: programa, linea, texto
    textos.py comprueba       que cada uno tiene su traduccion en tools/traducciones.tsv y que ninguna sobra
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402

ESCRIBE = re.compile(r'^(PRINT|INPUT "|LM\$=|A\$\(I\)=|B\$\(I\)=|DATA .*[ア-ン])')


def limpia(t):
    return re.sub(r" +", " ", B.junta(t)).strip()


def en_programa(p):
    r = []
    for _, n, b in B.lineas(B.leido(p))[0]:
        for _, _, o in B.ordenes(b):
            o = o.strip()
            if ESCRIBE.match(o):
                for q in re.findall(r'"([^"]*)"?', o):
                    if re.search(r"[ァ-ン]|[A-Za-z]{2}|W +[Aa]", q):    # sin las rayas, los asteriscos y los X= Y=
                        r.append((p, n, limpia(q)))
    return r


def maptitle(b=None):
    """[(nombre, X, Y)] de MAPTITLE y cuantos mapas dice que hay."""
    v = (b or D.lee("MAPTITLE")).split(b"\x1a")[0].split(b"\r\n")
    return int(v[0]), [(limpia(B.letras(v[1 + 3 * i])), int(v[2 + 3 * i]), int(v[3 + 3 * i])) for i in range(10)]


def textos():
    r = [t for p in B.PROGRAMAS for t in en_programa(p)]
    r += [("MAPTITLE", i + 1, n) for i, (n, _, _) in enumerate(maptitle()[1]) if n]
    return r


def traducciones():
    """{texto como se ve: (castellano, ingles)}"""
    r = {}
    with open(os.path.join(AQUI, "traducciones.tsv"), encoding="utf-8") as f:
        for x in f.read().split("\n"):
            if x:
                j, es, en = x.split("\t")
                assert j not in r, j
                r[j] = (es, en)
    return r


def comprueba():
    ts, tr = textos(), traducciones()
    faltan = [x for x in ts if x[2] not in tr]
    sobran = set(tr) - {x[2] for x in ts}
    for x in faltan:
        print("  SIN TRADUCIR: %s %d %s" % x)
    for x in sobran:
        print("  SOBRA: %s" % x)
    print("  %d textos, %d distintos, %d traducidos" % (len(ts), len({x[2] for x in ts}), len(tr)))
    return 1 if faltan or sobran else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1:] == ["comprueba"]:
        sys.exit(comprueba())
    for x in textos():
        print("%s\t%d\t%s" % x)
