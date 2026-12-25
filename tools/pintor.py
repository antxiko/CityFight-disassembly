#!/usr/bin/env python3
"""La pantalla del juego, dibujada aqui: cada orden de dibujo del BASIC (LINE, PSET, PRINT, COPY, CLS...) se lee del disco y se ejecuta sobre
nuestro lienzo, con las imagenes y los mapas sacados del disco. El juego de verdad, en tools/maquina.py, corre al lado y solo da dos cosas: el
valor de las variables y el momento de cada orden. En cada pregunta se comparan las dos pantallas, punto por punto.

De fuera del disco solo sale la letra: la del MSX japones, de su BIOS (0x1BBF), que es la que usa el juego.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import maquina as M  # noqa: E402

PAL = [0, 0, 0o611, 0o733, 0o117, 0o327, 0o151, 0o627, 0o171, 0o373, 0o661, 0o664, 0o411, 0o265, 0o555, 0o777]    # la de fabrica: el juego no la toca
PALETA = [tuple(v * 255 // 7 for v in (p >> 3 & 7, p >> 6 & 7, p & 7)) for p in PAL]
DIBUJA = ("SCREEN", "COLOR", "WIDTH", "CLS", "SET", "LINE", "PSET", "PRINT", "LOCATE", "INPUT", "COPY", "BLOAD", "VPOKE", "POKE")
USR = "USR"


def letra():
    with open(M.roms()[0], "rb") as f:
        b = f.read()
    p = b[4] | b[5] << 8                                               # 0x0004: donde esta la letra
    return b[p:p + 2048]


def bytes_de_disco(nombre):
    n = nombre.upper()
    return D.lee(n)


def fichero_dibujo(b):
    """Un fichero de COPY: ancho, alto y los puntos seguidos, dos por byte."""
    an, al = b[0] | b[1] << 8, b[2] | b[3] << 8
    p = bytearray()
    for x in b[4:]:
        p += bytes((x >> 4, x & 15))
    return an, al, bytes(p[:an * al])


class Cuenta:
    """Las cuentas de una orden: numeros, letras y variables, que se le piden al juego."""

    def __init__(self, piezas, m):
        self.p, self.i, self.m = piezas, 0, m

    def ve(self):
        while self.i < len(self.p) and self.p[self.i][1] == " ":
            self.i += 1
        return self.p[self.i][1] if self.i < len(self.p) else ""

    def coge(self, t=None):
        v = self.ve()
        if t is not None and v != t:
            raise ValueError("esperaba %s y hay %s en %s" % (t, v, "".join(x[1] for x in self.p)))
        self.i += 1
        return v

    def todo(self):
        a = self.suma()
        while self.ve() in ("=", "<", ">"):
            o = self.coge()
            b = self.suma()
            a = -int(a == b if o == "=" else a < b if o == "<" else a > b)
        return a

    def suma(self):
        a = self.resto()
        while self.ve() in ("+", "-"):
            a = a + self.resto() if self.coge() == "+" else a - self.resto()
        return a

    def resto(self):
        a = self.entera()
        while self.ve() == "MOD":
            self.coge()
            a = int(a) % int(self.entera())
        return a

    def entera(self):
        a = self.por()
        while self.ve() == "\\":
            self.coge()
            a = int(a) // int(self.por())
        return a

    def por(self):
        a = self.uno()
        while self.ve() in ("*", "/"):
            a = a * self.uno() if self.coge() == "*" else a / self.uno()
        return a

    def uno(self):
        v = self.ve()
        z = self.p[self.i][0]
        if v == "-":
            self.coge()
            return -self.uno()
        if v == "(":
            self.coge()
            a = self.todo()
            self.coge(")")
            return a
        if v == '"':
            self.i += 1
            o = b""
            while self.i < len(self.p) and self.p[self.i][1] != '"':
                o += self.p[self.i][0]
                self.i += 1
            self.i += 1
            return o
        if v.startswith("&H"):
            self.coge()
            return int(v[2:], 16)
        if z[0] in (0x0E, 0x0F, 0x1C, 0x1D) or 0x11 <= z[0] <= 0x1A:
            self.coge()
            return float(v) if "." in v else int(v)
        if v in ("CHR$", "SPACE$", "VPEEK", "VAL", "STR$", "PEEK"):
            self.coge()
            self.coge("(")
            a = self.todo()
            self.coge(")")
            return {"CHR$": lambda: bytes([int(a)]), "SPACE$": lambda: b" " * int(a), "VPEEK": lambda: self.m.vram[int(a)],
                    "VAL": lambda: int(a or 0), "STR$": lambda: numero(a).rstrip(), "PEEK": lambda: self.m.lee(int(a))}[v]()
        if v.isalpha() and len(z) == 1:
            n = ""
            while self.i < len(self.p) and len(self.p[self.i][0]) == 1 and self.p[self.i][1].isalnum() and self.p[self.i][0][0] == ord(self.p[self.i][1]):
                n += self.p[self.i][1]
                self.i += 1
            if self.i < len(self.p) and self.p[self.i][1] == "$":
                n = n[:2] + "$"
                self.i += 1
            n = n[:2] if not n.endswith("$") else n
            if self.ve() != "(":
                return self.m.crudo(n)
            self.coge("(")
            ix = [int(self.todo())]
            while self.ve() == ",":
                self.coge()
                ix.append(int(self.todo()))
            self.coge(")")
            return self.m.crudo(n, *ix)
        raise ValueError("no se que es %r en %s" % (v, "".join(x[1] for x in self.p)))


def numero(v):
    """Un numero como lo escribe PRINT: un hueco para el signo y otro detras."""
    v = int(v) if v == int(v) else v
    return ((" " if v >= 0 else "-") + str(abs(v)) + " ").encode()


def con_formato(f, args):
    """PRINT USING: # las cifras, & & un hueco para letras."""
    o, i, args = b"", 0, list(args)
    while i < len(f):
        if f[i] == 0x23:
            j = i
            while j < len(f) and f[j] == 0x23:
                j += 1
            if not args:
                return o
            s = str(int(args.pop(0))).encode()
            o += s.rjust(j - i) if len(s) <= j - i else b"%" + s
            i = j
        elif f[i] == 0x26:
            j = f.index(b"&", i + 1)
            if not args:
                return o
            o += args.pop(0)[:j - i + 1].ljust(j - i + 1)
            i = j + 1
        else:
            o += f[i:i + 1]
            i += 1
    return o


class Pintor:
    def __init__(self, m):
        self.m, self.letra = m, letra()
        self.pag = [bytearray(512 * 256), bytearray(512 * 256)]
        self.ve, self.va = 0, 0                                        # la pagina que se ve y en la que se pinta
        self.modo, self.ancho = 0, 40
        self.tinta, self.papel = 15, 4
        self.x = self.y = 0
        self.cx = self.cy = 0
        self.nombres = [bytearray(b" " * 80) for _ in range(27)]
        self.ordenes, self.hechas, self.dibujos = {}, 0, []
        self.pendiente = None
        self.al_cambiar = None                                         # (reloj) cuando acaba una orden que cambia lo que se ve
        for k, p in enumerate(B.PROGRAMAS):
            for a, n, b in B.lineas(B.leido(p))[0]:
                pz = list(B.trozos(b))
                for i, z, _ in B.ordenes(b):
                    q = [(d, t) for j, d, t in pz if i <= j < z]
                    while q and q[0][1] == " ":
                        q, i = q[1:], i + 1
                    while q and q[-1][1] in (":", " ", "THEN"):
                        q.pop()
                    if q and q[0][1] == "ELSE":
                        q, i = q[1:], i + 2                            # el ELSE lleva dos bytes delante de su orden
                        while q and q[0][1] == " ":
                            q, i = q[1:], i + 1
                    ts = [t for _, t in q]
                    if ts and (ts[0] in DIBUJA or USR in ts and "DEF" not in ts):
                        if ts[0] == "PRINT" and ts[1:].count("2") and "".join(ts).replace(" ", "").startswith("PRINT#2"):
                            continue
                        if ts[0] == "INPUT" and "#" in ts[:3] or ts[0] == "POKE" and False:
                            continue
                        self.ordenes[k, a + 4 + i] = (p, n, q)
                        m.para_orden[k][a + 4 + i] = 1
        m.al_pintar = self.llega
        m.al_disco = None

    # ------------------------------------------------------------ lo que hay dibujado
    def suelta(self):
        """La orden anterior ya ha acabado."""
        if self.pendiente:
            self.pendiente = False
            if self.al_cambiar:
                self.al_cambiar(self.m._fin_orden.value or self.m.reloj)

    def llega(self, hl):
        self.suelta()
        p, n, q = self.ordenes[M.PROGRAMAS.index(self.m.programa), hl]
        self.hechas += 1
        self.donde = (p, n)
        c = Cuenta(q, self.m)
        o = c.coge()
        ts = [t for _, t in q]
        if USR in ts and o not in ("PRINT",):
            self.ventana()
        else:
            getattr(self, "o_" + o.lower())(c)
        self.pendiente = o not in ("LOCATE", "COLOR", "POKE", "BLOAD")

    def punto(self, x, y, c):
        if 0 <= x < 512 and 0 <= y < 256:
            self.pag[self.va][y * 512 + x] = c

    def cuadro(self, x, y, an, al, p, ancho=None):
        ancho = ancho or an
        for j in range(al):
            d = (y + j) * 512 + x
            self.pag[self.va][d:d + an] = p[j * ancho:j * ancho + an]

    def escribe(self, s):
        if not self.modo:
            return self.texto(s)
        i = 0
        while i < len(s):
            c = s[i]
            if c == 13:
                self.x = 0
            elif c == 10:
                self.y += 8
            else:
                for j in range(8):
                    f = self.letra[c * 8 + j]
                    for k in range(8):
                        self.punto(self.x + k, self.y + j, self.tinta if f & 0x80 >> k else self.papel)
                self.x += 8
            i += 1

    def texto(self, s):
        for c in s:
            if c == 13:
                self.cx = 0
            elif c == 10:
                self.cy += 1
            else:
                self.nombres[self.cy][self.cx] = c
                self.cx += 1
                if self.cx == self.ancho:
                    self.cx, self.cy = 0, self.cy + 1

    # ------------------------------------------------------------ las ordenes
    def o_poke(self, c):
        pass

    def o_screen(self, c):
        self.modo = c.todo()
        self.ve = self.va = 0
        self.cls()

    def cls(self):
        if self.modo:
            self.pag[self.va][:512 * 212] = bytes([self.papel]) * (512 * 212)
        else:
            self.nombres = [bytearray(b" " * 80) for _ in range(27)]
            self.cx = self.cy = 0

    def o_cls(self, c):
        self.cls()

    def o_width(self, c):
        self.ancho = c.todo()
        self.cls()

    def o_color(self, c):
        if c.ve() == "=":
            return
        self.tinta = c.todo()
        if c.ve() == ",":
            c.coge()
            self.papel = c.todo()

    def o_set(self, c):
        for t in "PAGE":
            c.coge(t)
        c.coge(" ") if False else None
        v = c.coge()
        c.coge(",")
        self.ve, self.va = int(v), c.todo()

    def pareja(self, c):
        c.coge("(")
        x = c.todo()
        c.coge(",")
        y = c.todo()
        c.coge(")")
        return int(x), int(y)

    def o_line(self, c):
        x, y = self.pareja(c)
        c.coge("-")
        z, w = self.pareja(c)
        co, f = self.tinta, ""
        if c.ve() == ",":
            c.coge()
            co = int(c.todo())
        if c.ve() == ",":
            c.coge()
            f = "".join(t for _, t in c.p[c.i:]).strip()
        self.x, self.y = z, w
        x, z, y, w = min(x, z), max(x, z), min(y, w), max(y, w)
        if f == "BF":
            for j in range(y, w + 1):
                self.pag[self.va][j * 512 + x:j * 512 + min(z, 511) + 1] = bytes([co]) * (min(z, 511) + 1 - x)
        else:
            assert f == "B" or x == z or y == w, "una raya inclinada"
            for i in range(x, z + 1):
                self.punto(i, y, co)
                self.punto(i, w, co)
            for j in range(y, w + 1):
                self.punto(x, j, co)
                self.punto(z, j, co)

    def o_pset(self, c):
        self.x, self.y = self.pareja(c)
        co = self.tinta
        if c.ve() == ",":
            c.coge()
            co = int(c.todo())
        self.punto(self.x, self.y, co)

    def o_print(self, c):
        if c.ve() == "#":
            c.coge()
            c.coge()
            if c.ve() == ",":
                c.coge()
        s, final = b"", b"\r\n"
        if c.ve() == "USING":
            c.coge()
            f = c.todo()
            c.coge(";")
            args = [c.todo()]
            while c.ve() == ";":
                c.coge()
                if not c.ve():
                    final = b""
                    break
                args.append(c.todo())
            while c.ve() == ",":
                c.coge()
                args.append(c.todo())
                if c.ve() == ";":
                    c.coge()
                    if not c.ve():
                        final = b""
            return self.escribe(con_formato(f, args) + final)
        while c.ve():
            if c.ve() == ";":
                c.coge()
                final = b"" if not c.ve() else final
                continue
            v = c.todo()
            s += v if isinstance(v, bytes) else numero(v)
            final = b"\r\n"
        self.escribe(s + final)

    def o_locate(self, c):
        self.cx = int(c.todo())
        c.coge(",")
        self.cy = int(c.todo())

    def o_input(self, c):
        self.texto(c.todo() + b"? ")

    def o_bload(self, c):
        n = c.todo().decode()
        if n.lower().endswith(".dat"):
            b = bytes(self.lee(n))
            p = b[1] | b[2] << 8
            assert p == 0xF000
            for i, x in enumerate(b[7:7 + 1297]):
                self.pag[0][p * 2 + 2 * i], self.pag[0][p * 2 + 2 * i + 1] = x >> 4, x & 15

    def lee(self, n):
        return D.Disco(self.m.imagen()).lee(n.upper())

    def o_vpoke(self, c):
        p = int(c.todo())
        c.coge(",")
        v = int(c.todo())
        self.pag[0][p * 2], self.pag[0][p * 2 + 1] = v >> 4, v & 15

    def o_copy(self, c):
        if c.ve() == "(":
            return                                                     # de la pantalla a un fichero: no pinta
        an, al, p = fichero_dibujo(self.lee(c.todo().decode()))
        c.coge("TO")
        x, y = self.pareja(c)
        v = self.va
        if c.ve() == ",":
            c.coge()
            if c.ve() not in (",", "PSET"):
                self.va = int(c.todo())
        self.cuadro(x, y, an, al, p)
        self.va = v

    def ventana(self):
        """El codigo maquina de PUT.BIN (0xDD50): 9 x 9 dibujos de 16 x 12, segun el terreno de cada casilla."""
        m = self.m
        vx, vy, kx, ky = m.w(0xDD6A), m.w(0xDD6C), m.lee(0xDD6E), m.lee(0xDD6F)
        for f in range(9):
            for k in range(9):
                t = 0xF000 + (ky - 1 + f) * 36 + kx - 1 + k
                t = (self.pag[0][t * 2 + 1] & 7) - 1
                for j in range(12):
                    d = (vy + 12 * f + j) * 512 + vx + 16 * k
                    self.pag[0][d:d + 16] = self.pag[1][j * 512 + 16 * t:j * 512 + 16 * t + 16]

    # ------------------------------------------------------------ verlo
    def imagen(self):
        from PIL import Image
        im = Image.new("P", (512, 212), self.papel)
        im.putpalette([v for c in PALETA for v in c])
        if self.modo:
            im.putdata(bytes(self.pag[self.ve][:512 * 212]))
            return im
        o = bytearray([self.papel]) * (512 * 212)
        for i in range(5):                                             # la ultima fila: las teclas de funcion, que el juego no quita
            t = self.m.lee(0xF87F + 16 * i, 16).split(b"\0")[0]
            t = bytes(c for c in t if c >= 32)[:self.ancho // 5 - 1]
            self.nombres[23][i * self.ancho // 5:i * self.ancho // 5 + len(t)] = t
        an = 1 if self.ancho > 40 else 2
        for f in range(26):
            for k in range(self.ancho):
                for j in range(8):
                    b = self.letra[self.nombres[f][k] * 8 + j]
                    y = 10 + f * 8 + j                              # 192 lineas, centradas en las 212
                    if b and y < 212:
                        for q in range(6):
                            if b & 0x80 >> q:
                                p = y * 512 + 16 + (k * 6 + q) * an
                                o[p:p + an] = bytes([self.tinta]) * an
        im.putdata(bytes(o))
        return im

    def distintos(self):
        """Cuantos puntos no son como los del juego. En SCREEN 7 se miran la pagina que se ve, los cinco terrenos de la 1 y el mapa de 0xF000,
        directamente en la VRAM; en modo texto, la pantalla pintada."""
        import numpy as np
        if not self.modo:
            a, b = np.asarray(self.imagen().convert("RGB")), np.asarray(self.m.foto())
            return int((a != b).any(2).sum())
        v = np.frombuffer(bytes(self.m.vram[:0x1D400]), np.uint8)
        v = np.stack([v >> 4, v & 15], 1).reshape(-1)
        n = np.frombuffer(bytes(self.pag[0]) + bytes(self.pag[1]), np.uint8)
        k = self.ve * 512 * 256
        mal = int((v[k:k + 512 * 212] != n[k:k + 512 * 212]).sum()) + int((v[0x1E000:0x1E000 + 2592] != n[0x1E000:0x1E000 + 2592]).sum())
        if self.ve == 0 and any(self.pag[1][:80]):
            mal += sum(int((v[j * 512:j * 512 + 80] != n[j * 512:j * 512 + 80]).sum()) for j in range(256, 268))
        if self.m.vr[2] >> 5 & 1 != self.ve or list(self.m.pal) != PAL:
            mal += 1
        return mal
