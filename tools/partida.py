#!/usr/bin/env python3
"""Partidas enteras, jugadas solo con las teclas desde que se enciende el MSX2.

Una partida es la lista de sus teclas (tools/partidas.json), en orden. Un numero detras de una tecla (x+30) son los cuadros que se esperan
antes de pulsarla: el juego gasta numeros al azar mientras pregunta, asi que con otras esperas sale otra partida. Con las mismas, siempre la misma.

    partida.py              las juega todas y dice como acaban
    partida.py NOMBRE       una, contandola
"""
import json
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import maquina as M  # noqa: E402

RUTA = os.path.join(AQUI, "partidas.json")
# que se pregunta: la linea que va a esperar la tecla
PREGUNTAS = {"MAIN": (1130, 5050, 10100, 10310, 11130, 20110, 25100, 25430, 26010, 30135, 30810, 30860, 30930, 30960, 35050, 58170),
             "INI": (60622, 60629, 60638, 60652), "AUTOEXEC.BAS": (240, 10060, 10150, 13000, 15020, 15210, 15410, 18100, 30210, 30400, 35100, 35600, 59140), "END": (340,)}
CORTO = {"izquierda": "<", "derecha": ">", "arriba": "^", "abajo": "v", "return": "=", "espacio": "_"}
LARGO = {v: k for k, v in CORTO.items()}


def partidas():
    with open(RUTA, encoding="utf-8") as f:
        return json.load(f)


class Partida:
    def __init__(self, m=None):
        self.m = m or M.Maquina()
        self.teclas, self.texto, self.pregunta = [], "", None
        self.diario = []                                               # (cuadro, texto) entre tecla y tecla
        self.al_parar = None
        self.para()

    def para(self):
        """Hasta la pregunta siguiente. Devuelve (programa, linea que pregunta)."""
        m = self.m
        todas = {n for v in PREGUNTAS.values() for n in v}
        while True:
            q = m.espera(tambien=todas)
            if q[1] in PREGUNTAS.get(q[0], ()):
                self.pregunta = q
                if q[1] not in M.ESPERAS[q[0]]:
                    continue
            elif q[1] not in M.ESPERAS.get(q[0], ()):
                continue
            if m.w(0xF3F8) != m.w(0xF3FA):
                continue
            t = re.sub(rb"\x1bY..", b" ", m.letras(), flags=re.S)             # LOCATE: se manda como ESC Y fila columna
            self.texto = B.junta(B.letras(bytes(c for c in t if c >= 32 and c != 127)))
            self.diario.append((m.cuadro, self.texto))
            if self.al_parar:
                self.al_parar(self)
            return self.pregunta

    def pulsa(self, k, antes=0):
        """Una tecla, con sus cuadros de espera antes. Las del teclado: 0-9, a-z, @, /, y < > ^ v = para los cursores y RETURN."""
        if antes:
            self.m.corre(antes)
            self.m.espera()
        self.teclas.append(k + ("+%d" % antes if antes else ""))
        self.m.toca(LARGO.get(k, k))
        return self.para()

    def juega(self, teclas):
        for t in teclas.split() if isinstance(teclas, str) else teclas:
            k, _, n = t.partition("+")
            self.pulsa(k, int(n or 0))
        return self.pregunta

    def guarda(self):
        return self.m.guarda(), list(self.teclas), self.pregunta, len(self.diario)

    def repon(self, g):
        self.m.repon(g[0])
        self.teclas, self.pregunta = list(g[1]), g[2]
        del self.diario[g[3]:]
        self.m.letras()


def cuenta(p):
    print("  %6d %-14s %s" % (p.m.cuadro, "%s:%d" % (p.pregunta[0][:4], p.pregunta[1]), p.texto))


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ps = partidas()
    for n in sys.argv[1:] or ps:
        g = Partida()
        if sys.argv[1:]:
            g.al_parar = cuenta
        g.juega(ps[n]["teclas"])
        print("%s: %d teclas, %.0f minutos de MSX, acaba en %s:%d\n   %s" % (n, len(g.teclas), g.m.cuadro / 3600, *g.pregunta, g.texto))


if __name__ == "__main__":
    main()
