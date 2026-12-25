#!/usr/bin/env python3
"""Juega las partidas de tools/partidas.json y compara cada pantalla con la nuestra (tools/pintor.py), punto por punto. De paso apunta que
ordenes del BASIC se han ejecutado (work/ordenes_NOMBRE.json).

    coteja.py [nombre ...]
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import maquina as M  # noqa: E402
import partida as P  # noqa: E402
import pintor  # noqa: E402


class Cotejada(P.Partida):
    """Una partida con nuestro lienzo al lado: cuenta las pantallas comparadas y las distintas."""

    def __init__(self, m=None, compara=True):
        m = m or M.Maquina()
        self.w, self.n, self.mal, self.compara = pintor.Pintor(m), 0, [], compara
        self._otro = None
        super().__init__(m)

    def para(self):
        r = super().para()
        self.w.suelta()
        if self.compara:
            self.n += 1
            d = self.w.distintos()
            if d:
                self.mal.append((self.n, r, d))
        return r


def ejecutadas(m):
    """{programa: lineas de las que se ha empezado alguna orden}"""
    r = {}
    for k, p in enumerate(B.PROGRAMAS):
        r[p] = [n for a, n, b in B.lineas(B.leido(p))[0] if any(m.ordenes[k][a + 4 + i] for i in range(len(b)))]
    return r


def coteja(teclas, m=None):
    g = Cotejada(m)
    g.juega(teclas)
    return g


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ps = P.partidas()
    mal = 0
    for n in sys.argv[1:] or ps:
        g = coteja(ps[n]["teclas"])
        mal += len(g.mal)
        print("%-13s %5d teclas, %4d pantallas iguales, %d distintas; %3.0f minutos de MSX, puntuacion %d; %s" % (
            n, len(g.teclas), g.n - len(g.mal), len(g.mal), g.m.cuadro / 3600, g.m.valor("SC"),
            "acaba" if g.pregunta[0] == "END" else "NO ACABA"), flush=True)
        with open(os.path.join(P.M.RAIZ, "work", "ordenes_%s.json" % n), "w", encoding="utf-8") as f:
            json.dump(ejecutadas(g.m), f)
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
