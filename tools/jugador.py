#!/usr/bin/env python3
"""El que busca las partidas: mira la memoria del juego para decidir y solo pulsa teclas. Lo que sale son listas de teclas (partidas.json).

El plan sale del programa: se gana al pisar el cuartel enemigo (linea 25417), al enemigo hay que encontrarlo (15300) y el que se mueve deja de
estar a la vista (25300). Asi que se corre: todos con la orden 3, por el camino mas corto que no cruce el rio, esquivando las minas (que estan en la memoria, no a la vista).

    jugador.py MAPA NIVEL MODO ENTRADA [linea de tiro] [semilla]     p. ej. 1 1 l 3 y 0
"""
import heapq
import json
import random
import sys

import partida as P

PASO = {(-1, 1): "1", (0, 1): "2", (1, 1): "3", (-1, 0): "4", (1, 0): "6", (-1, -1): "7", (0, -1): "8", (1, -1): "9"}


class Corredor:
    def __init__(self, mapa, nivel=1, modo="l", entrada="3", tiro="y", semilla=0, corren=range(1, 10), g=None):
        self.az = random.Random(semilla)
        self.g = g or P.Partida()
        self.corren = set(corren)
        for k in ("1", str(mapa - 1), "y", tiro, modo, str(nivel), entrada):
            self.g.pulsa(k, self.az.randrange(0, 60) if semilla else 0)
        self.ctx = None
        self.lleva = {}

    def lee(self):
        m = self.g.m
        self.A, self.B, self.F = m.matriz("A"), m.matriz("B"), {tuple(x) for x in m.matriz("F")}
        self.v = {k: m.valor(k) for k in ("MX", "MY", "MP", "TU", "FF", "FM", "I", "M", "MF")}
        self.mapa = m.cuadricula()

    def terreno(self, x, y):
        return self.mapa[(y - 1) * 36 + x - 1] if 1 <= x <= 36 and 1 <= y <= 36 else 3

    def distancias(self):
        """Lo que cuesta llegar al cuartel desde cada casilla: un paso cada una, y pisar una mina o una casilla con enemigos, como seis y tres mas."""
        meta = (self.v["MX"], self.v["MY"])
        d, c = {}, [(0, meta)]
        minas = self.F if self.v["FF"] == 0 else set()
        ocupadas = {(b[5], b[6]) for b in self.B if b[4] > 0} - {meta}
        while c:
            n, (x, y) = heapq.heappop(c)
            if (x, y) in d:
                continue
            d[x, y] = n
            n += 1 + 6 * ((x, y) in minas) + 3 * ((x, y) in ocupadas)
            for a, b in PASO:
                q = (x + a, y + b)
                if q not in d and self.terreno(*q) != 3:
                    heapq.heappush(c, (n, q))
        return d

    def decide(self):
        """La tecla para la pregunta que hay en la pantalla."""
        q = self.g.pregunta[1]
        self.lee()
        if q == 1130:
            i = self.v["I"]
            return "3" if i in self.corren or i == 0 and self.cerca() else "0"
        if q == 5050:
            return "y"
        if q == 10100:
            d = self.distancias()
            c = [(d.get((a[5], a[6]), 999), i) for i, a in enumerate(self.A) if a[4] > 0 and not a[2] and a[3] and abs(a[8]) < 2]
            c = [x for x in c if x[0] < 999]
            if self.v["MF"] == 1 or not c:
                return "@"
            return chr(97 + self.cual(c))
        if q == 25100:
            a = self.A[self.v["M"]]
            d = self.distancias()
            op = [(d.get((a[5] + x, a[6] + y), 999), self.az.random(), k) for (x, y), k in PASO.items() if self.terreno(a[5] + x, a[6] + y) != 3]
            return min(op)[2]
        return {25430: "n", 11130: "n", 30135: "n", 30810: "n", 35050: "n", 26010: "n", 10310: "2"}[q]

    def cerca(self):
        return True

    def cual(self, c):
        return min(c)[1]

    def juega(self, tope=60, cuenta=None):
        """Hasta la pantalla final o hasta el turno tope. Devuelve True si se ha tomado el cuartel."""
        while self.g.pregunta[0] == "MAIN":
            if cuenta and self.g.pregunta[1] == 10100:
                self.lee()
                cuenta(self)
            k = self.decide()
            self.g.pulsa(k)
            if self.g.pregunta[0] == "MAIN" and self.g.m.valor("TU") > tope:
                return False
        return "ミゴト" in self.g.texto


class Tirador(Corredor):
    """Para sacar la mejor nota: antes de entrar se dispara de lejos. Una ametralladora tira 10 veces por hombre y hasta tres rondas (31200), y se
    puede tirar a cualquier casilla, se vea o no a quien la ocupa (31000)."""

    def __init__(self, *a, faltan=0, **k):
        self.faltan = faltan                                           # con cuantos enemigos en pie se entra ya en el cuartel
        super().__init__(*a, **k)

    def blancos(self, a):
        """Los enemigos a ocho casillas, y cuantos hombres se espera quitarles con una ronda."""
        r = []
        for i, b in enumerate(self.B):
            if b[4] > 0 and abs(b[5] - a[5]) <= 8 and abs(b[6] - a[6]) <= 8 and self.primero(i):
                t = a[4] * (10 if self.A.index(a) > 9 else 4) * (.5 if self.terreno(b[5], b[6]) in (2, 5) else 1) * .16
                r.append((min(b[4], t), -b[4], i))
        return sorted(r, reverse=True)

    def primero(self, i):
        """El tiro le da al primero de la lista que este en la casilla."""
        b = self.B[i]
        return not any(c[4] > 0 and c[5:7] == b[5:7] for c in self.B[:i])

    def quedan(self):
        return sum(b[4] > 0 for b in self.B[:self.v["FM"] + 1])

    def decide(self):
        q = self.g.pregunta[1]
        self.lee()
        fin = self.quedan() <= self.faltan or self.v["TU"] > 38
        if q == 1130 and not fin:
            a = self.A[self.v["I"]]
            if self.v["I"] and a[1] > 0 and self.blancos(a) and self.blancos(a)[0][0] > .7:
                return "4"
            return "3"
        if q == 10100 and not fin:
            # primero los que disparan, y las ametralladoras antes
            t = [i for i in range(11, 0, -1) if self.A[i][4] > 0 and not self.A[i][2] and self.A[i][3] == 4 and abs(self.A[i][8]) < 2 and self.A[i][1] > 0]
            for i in t:
                if self.blancos(self.A[i]) and self.cerca_mando(i):
                    return chr(97 + i)
        if q == 30810:
            a = self.A[self.v["M"]]
            if a[1] > 0 and self.blancos(a):
                return "y"
            return "n"
        if q == 30860:
            a = self.A[self.v["M"]]
            return str(min(a[1], 3 if self.v["M"] > 9 else 2))
        if q in (30930, 30960):
            if not self.lleva.get("cifras"):
                a = self.A[self.v["M"]]
                c = self.blancos(a)
                b = self.B[c[0][2]] if c else [0, 0, 0, 0, 0, a[5], a[6]]
                n = b[5] if q == 30930 else b[6]
                self.lleva["cifras"] = list("%02d=" % n)
            return self.lleva["cifras"].pop(0)
        if q == 25100 and not fin:
            a = self.A[self.v["M"]]
            d = self.distancias()
            op = [(d.get((a[5] + x, a[6] + y), 999), self.az.random(), k, (a[5] + x, a[6] + y)) for (x, y), k in PASO.items() if self.terreno(a[5] + x, a[6] + y) != 3]
            cuartel = (self.v["MX"], self.v["MY"])
            op = [o for o in op if o[3] != cuartel and o[0] >= 3] or op
            return min(op)[2]
        return super().decide()

    def valor(self):
        """Como va: los hombres de cada lado y lo que falta para llegar."""
        self.lee()
        d = self.distancias()
        return 20 * sum(a[4] for a in self.A) - 20 * sum(b[4] for b in self.B) - sum(d.get((a[5], a[6]), 60) for a in self.A if a[4] > 0) / 12

    def busca(self, variantes=5, tope=75, cuenta=None):
        """Cada turno se juega varias veces, con otras esperas entre teclas, y se sigue con la que mejor sale."""
        while self.g.pregunta[0] == "MAIN":
            g, t = self.g.guarda(), self.g.m.valor("TU")
            mejor = None
            for k in range(variantes):
                self.g.repon(g)
                self.lleva = {}
                primera = True
                while self.g.pregunta[0] == "MAIN" and self.g.m.valor("TU") == t:
                    self.g.pulsa(self.decide(), self.az.randrange(1, 90) if primera and k else 0)
                    primera = False
                if self.g.pregunta[0] == "END":
                    v = 10 ** 6 + self.g.m.valor("SC")
                else:
                    v = self.valor()
                if mejor is None or v > mejor[0]:
                    mejor = v, self.g.guarda(), self.g.texto
            self.g.repon(mejor[1])
            self.g.texto = mejor[2]
            if cuenta:
                cuenta(self, t, mejor[0])
            if t > tope:
                return False
        return "ミゴト" in self.g.texto

    def cerca_mando(self, i):
        a, c = self.A[i], self.A[0]
        return c[4] < 1 or abs(a[5] - c[5]) * abs(a[6] - c[6]) <= 100


class Perdedor(Corredor):
    """Para perder: todos al lado del cuartel, sin entrar, asaltando a pecho descubierto."""

    def decide(self):
        q = self.g.pregunta[1]
        if q == 25430:
            return "y"
        if q == 35050:
            return "y"
        k = super().decide()
        if q == 25100:
            a = self.A[self.v["M"]]
            cuartel = (self.v["MX"], self.v["MY"])
            op = [(abs(a[5] + x - cuartel[0]) + abs(a[6] + y - cuartel[1]), self.az.random(), k) for (x, y), k in PASO.items()
                  if self.terreno(a[5] + x, a[6] + y) != 3 and (a[5] + x, a[6] + y) != cuartel]
            if self.distancias().get((a[5], a[6]), 99) < 4:
                return min(op)[2]
        return k


class Variado(Tirador):
    """Para ensenar todo lo que se puede hacer: unos buscan, otros disparan y otros asaltan."""

    def vecino(self, a):
        """Un enemigo en un recuadro de los que alcanza la busqueda."""
        for b in self.B:
            if b[4] > 0 and abs((b[5] + 2) // 3 - (a[5] + 2) // 3) <= 2 and abs((b[6] + 2) // 3 - (a[6] + 2) // 3) <= 2:
                return b
        return None

    def cercano(self, a):
        return min(((max(abs(b[5] - a[5]), abs(b[6] - a[6])), i) for i, b in enumerate(self.B) if b[4] > 0), default=(99, 0))

    def decide(self):
        q = self.g.pregunta[1]
        self.lee()
        i = self.v["I"] if q == 1130 else self.v["M"]
        a = self.A[i] if q in (1130, 10310, 11130, 20110, 25100, 25430, 30810) else None
        if self.v["TU"] > 25 or self.quedan() <= 1:
            return {25430: "n"}.get(q) or Corredor.decide(self) if q not in (30810, 11130, 10310, 20110) else {10310: "2", 20110: "="}.get(q, "n")
        if q == 1130:
            if a[7]:
                return "4"
            n = self.cercano(a)[0]
            if i in (1, 2, 3) and self.vecino(a):
                return "2" if i == 3 else "1"
            if i > 7 and self.blancos(a) and a[1] > 0:
                return "4"
            return "3" if n > 3 or i in (4, 5, 6) else "4" if a[1] > 0 else "3"
        if q == 10100:
            c = [k for k in (1, 2, 3, 4, 5, 6, 11, 10, 9, 8, 7, 0) if self.A[k][4] > 0 and not self.A[k][2] and self.A[k][3] and abs(self.A[k][8]) < 2]
            return chr(97 + c[0]) if c else "@"
        if q == 10310:
            return "1" if self.vecino(a) else "2"
        if q == 20110:
            b = self.vecino(a)
            m = self.g.m
            if not b:
                return "="
            x, y = (b[5] + 2) // 3 - m.valor("FX"), (b[6] + 2) // 3 - m.valor("FY")
            return "<" if x < 0 else ">" if x > 0 else "^" if y < 0 else "v" if y > 0 else "="
        if q in (11130, 30135, 35050):
            return "y"
        if q == 25100:
            n, k = self.cercano(a)
            if i in (4, 5, 6) and n < 9:
                b = self.B[k]
                if (b[5], b[6]) == (self.v["MX"], self.v["MY"]):
                    return Tirador.decide(self)
                op = [(abs(a[5] + x - b[5]) + abs(a[6] + y - b[6]), self.az.random(), t) for (x, y), t in PASO.items()
                      if self.terreno(a[5] + x, a[6] + y) != 3 and (a[5] + x, a[6] + y) != (self.v["MX"], self.v["MY"])]
                return min(op)[2]
        if q == 25430:
            return "y" if any(b[4] > 0 and b[5:7] == a[5:7] for b in self.B) else "n"
        if q == 30810:
            return "y" if a[1] > 0 and self.blancos(a) else "n"
        return super().decide()


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    a = sys.argv[1:] + ["y", "0"][len(sys.argv) - 5:]
    j = Corredor(int(a[0]), int(a[1]), a[2], a[3], a[4], int(a[5]))
    visto = [0]

    def di(j):
        if j.v["TU"] != visto[0]:
            visto[0] = j.v["TU"]
            print("turno", visto[0], "cuadro", j.g.m.cuadro, [(chr(65 + i), a[5], a[6], a[4]) for i, a in enumerate(j.A) if a[4]], "enemigos", sum(b[4] > 0 for b in j.B))
    print(j.juega(cuenta=di), len(j.g.teclas), j.g.m.cuadro / 3600)
    print(j.g.texto)
    print(json.dumps(" ".join(j.g.teclas)))
