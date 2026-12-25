#!/usr/bin/env python3
"""Los fallos, contados en las partidas de tools/partidas.json, sin tocar la memoria: los fuegos conjuntos (linea 40000), a donde iban y a quien
le han quitado hombres, y los pelotones enemigos que se borran al juntarse consigo mismos (linea 15750).

    observa.py [nombre ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402
import partida as P  # noqa: E402

MIRA = (40000, 41000, 15750, 16160)


def observa(teclas):
    m = M.Maquina()
    r = {"conjuntos": [], "borrados": [], "huidas": 0, "ataques": 0}
    antes = {}
    vieja = m.hasta

    def hasta(*pcs, lineas=(), tope=60000):
        while True:
            q = vieja(*pcs, lineas=set(lineas) | set(MIRA), tope=tope)
            if q not in MIRA or m.programa != "MAIN" or (m.z.h << 8 | m.z.l) != M.PRIMERA["MAIN"][q]:
                if q in lineas or q in pcs:
                    return q
                continue
            if q == 40000:
                z = m.valor("FZ")
                antes["b"] = [b[4] for b in m.matriz("B")]
                antes["d"] = (m.crudo("B", z, 5), m.crudo("B", z, 6), m.valor("FX"), m.valor("FY"), z)
            elif q == 41000:
                x, y, fx, fy, z = antes["d"]
                b = [k[4] for k in m.matriz("B")]
                r["conjuntos"].append({"blanco": (x, y), "tira_a": (fx, fy), "bajas_del_blanco": antes["b"][z] - b[z], "bajas": sum(antes["b"]) - sum(b), "aciertos": m.valor("DW")})
            elif q == 16160:
                r["ataques"] += 1
            else:
                if m.valor("SS") == m.valor("M") and m.crudo("B", m.valor("M"), 0) < -1:
                    r["borrados"].append((m.valor("TU"), m.valor("M"), m.crudo("B", m.valor("M"), 4)))
                elif m.crudo("B", m.valor("M"), 6) < 2 and m.valor("SY") < 0:
                    r["huidas"] += 1
    m.hasta = hasta
    g = P.Partida(m)
    g.juega(teclas)
    return r


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ps = P.partidas()
    for n in sys.argv[1:] or ps:
        r = observa(ps[n]["teclas"])
        c = r["conjuntos"]
        print("%s: %d ataques del enemigo; %d fuegos conjuntos, %d de ellos con aciertos, %d con bajas en el blanco, %d con bajas en alguien; %d pelotones borrados solos %s; %d huidos" % (
            n, r["ataques"], len(c), sum(x["aciertos"] > 0 or False for x in c), sum(x["bajas_del_blanco"] > 0 for x in c), sum(x["bajas"] > 0 for x in c), len(r["borrados"]), r["borrados"], r["huidas"]), flush=True)
        for x in c[:4]:
            print("    ", x)


if __name__ == "__main__":
    main()
