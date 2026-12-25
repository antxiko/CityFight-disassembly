#!/usr/bin/env python3
"""El juego, ejecutado entero en tools/maquina.c: se enciende el MSX2, la BIOS arranca del disco y el BASIC hace lo demas.

Hacen falta tres ROM de un MSX2 japones (BIOS con BASIC, SUB-ROM y disco), que no se distribuyen: las rutas, en MSX2_ROMS
(separadas por ;) o las de abajo.

    m = Maquina(); m.espera()        hasta que el programa se quede esperando una tecla; devuelve (programa, linea)
    m.toca("1")                      aprieta y suelta una tecla
    m.foto().save("x.png")           lo que se ve, 512 x 212
"""
import ctypes as ct
import hashlib
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402

FUENTE = os.path.join(AQUI, "maquina.c")
with open(FUENTE, "rb") as _f:                                         # una por version: puede haber otra en marcha
    DLL = os.path.join(RAIZ, "work", "maquina_%s.dll" % hashlib.md5(_f.read()).hexdigest()[:8])
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
ROMS = ["hb-f900_basic-bios2.rom", "hb-f900_msx2sub.rom", "hb-f900_disk.rom"]
# la matriz del teclado japones: fila y bit
TECLAS = {"espacio": (8, 0), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "derecha": (8, 7), "stop": (7, 4), "ctrl": (6, 1), "shift": (6, 0),
          "return": (7, 7), "@": (1, 5), "/": (2, 4)}
TECLAS.update({str(i): (i >> 3, i & 7) for i in range(10)})
TECLAS.update({c: ((i + 22) >> 3, (i + 22) & 7) for i, c in enumerate("abcdefghijklmnopqrstuvwxyz")})
PROGRAMAS = ["AUTOEXEC.BAS", "INI", "MAIN", "END", "SAMPLE", ""]
MARCA = {0x16: 0, 0x51: 1, 0x22: 2, 0x15: 3, 0x0F: 4}
# las lineas donde cada programa se queda preguntando por el teclado (INKEY$)
ESPERAS = {"AUTOEXEC.BAS": (40010,), "INI": (60679,), "MAIN": (50010, 50600, 58170, 5050), "END": (350,), "SAMPLE": (999,)}
PRIMERA = {p: {n: a + 4 for a, n, _ in B.lineas(B.leido(p))[0]} for p in B.PROGRAMAS}    # donde empieza lo que dice cada linea
CUADRO = 228 * 262                                                     # ciclos del Z80


def roms():
    v = os.environ.get("MSX2_ROMS")
    if v:
        return v.split(";")
    for c in (os.path.expanduser("~/Documents"), os.path.join(RAIZ, "..", "..", "..")):
        d = os.path.join(c, "openMSX", "share", "systemroms")
        if os.path.exists(os.path.join(d, ROMS[0])):
            return [os.path.join(d, r) for r in ROMS]
    raise RuntimeError("hacen falta las tres ROM de un MSX2 japones (variable MSX2_ROMS)")


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


class Maquina:
    ultima = None                                                      # la que se ha encendido la ultima

    def __init__(self, disco=None, ciega=True):
        if not os.path.exists(DLL):
            subprocess.check_call([GCC, "-O2", "-shared", "-static", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)                                      # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)                                # noqa: E731
        self.ram, self.vram, self.vr = v("ram", ct.c_uint8 * 0x20000), v("vram", ct.c_uint8 * 0x20000), v("vr", ct.c_uint8 * 64)
        self.teclas, self.pal, self.z = v("teclas", ct.c_uint8 * 16), v("pal", ct.c_uint16 * 16), v("z", Z)
        self.px, self.mapa = v("cuadro_px", ct.c_uint16 * (212 * 512)), v("mapa", ct.c_uint8 * 4)
        self._paradas, self._np, self._parado, self._mal = v("paradas", ct.c_int * 64), v("n_paradas", ct.c_int), v("parado", ct.c_int), v("desconocida", ct.c_int)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self.fuera, self.protegido, self.cambiado, self._ciega = (v(n, ct.c_int) for n in ("fuera", "protegido", "cambiado", "ciega"))
        self.ordenes, self.para_linea, self._linea = v("ordenes", (ct.c_uint32 * 65536) * 6), v("para_linea", ct.c_uint8 * 65536), v("linea_parada", ct.c_int)
        self.para_orden, self._orden, self._fin_orden = v("para_orden", (ct.c_uint8 * 65536) * 6), v("orden_parada", ct.c_int), v("fin_orden", ct.c_int64)
        self.al_pintar = None                                          # lo llama hasta() delante de cada orden apuntada en para_orden
        self._letras, self._nle = v("letras", ct.c_uint8 * 65536), v("n_letras", ct.c_int)
        self.grabados, self._cuadro, self._reloj = v("n_escritos", ct.c_int), v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        self._disco = v("disco", ct.c_uint8 * 368640)
        for n, r in zip(("bios", "subrom", "discorom"), roms()):
            with open(r, "rb") as f:
                b = f.read()
            t = 0x8000 if n == "bios" else 0x4000
            ct.memmove(v(n, ct.c_uint8 * t), b[:t], min(t, len(b)))
        self.mete(disco or D.abre().b)
        d.prepara()
        self._ciega.value = int(ciega)
        Maquina.ultima = self
        self.cada = None                                               # lo que se hace al acabar cada cuadro

    cuadro = property(lambda s: s._cuadro.value)
    reloj = property(lambda s: s._reloj.value)

    # ------------------------------------------------------------ la memoria y el BASIC
    def lee(self, a, n=1):
        r = bytes(self.ram[(self.mapa[(a + i) >> 14 & 3] & 7) << 14 | (a + i & 0x3FFF)] for i in range(n))
        return r[0] if n == 1 else r

    def w(self, a):
        return self.lee(a) | self.lee(a + 1) << 8

    def pon(self, a, *v):
        for i, b in enumerate(v):
            self.ram[(self.mapa[(a + i) >> 14] & 7) << 14 | (a + i & 0x3FFF)] = b

    programa = property(lambda s: PROGRAMAS[MARCA.get(s.lee(0x8001), 5)])
    linea = property(lambda s: s.w(0xF41C))

    def _hueco(self, nombre, matriz=False):
        """Donde esta el valor de una variable (o el principio de una matriz), y su tipo."""
        a, fin = self.w(0xF6C2 + 2 * matriz), self.w(0xF6C4 + 2 * matriz)
        while a < fin:
            t, c = self.lee(a), self.lee(a + 1, 2)
            n = c.rstrip(b"\0").decode("latin-1") + ("$" if t == 3 else "")
            if n == nombre:
                return a + 3, t
            a += 3 + t if not matriz else 5 + self.w(a + 3)
        return None, None

    def _saca(self, a, t):
        if t == 3:
            n, p = self.lee(a), self.w(a + 1)
            return B.letras(self.lee(p, n)) if n > 1 else B.letras(bytes([self.lee(p)])) if n else ""
        if t == 2:
            return int.from_bytes(self.lee(a, 2), "little", signed=True)
        b = self.lee(a, t)                                             # con decimales: signo y exponente, y dos cifras por byte
        return (-1 if b[0] & 0x80 else 1) * int(b[1:].hex()) * 10.0 ** ((b[0] & 0x7F) - 64 - 2 * (t - 1)) if b[0] else 0.0

    def valor(self, nombre):
        a, t = self._hueco(nombre)
        if a is None:
            return "" if nombre.endswith("$") else 0
        return self._saca(a, t)

    def crudo(self, nombre, *ix):
        """Una variable, o un dato de una matriz; las letras, en bytes."""
        a, t = self._hueco(nombre, bool(ix))
        if a is None:
            return b"" if nombre.endswith("$") else 0
        if ix:
            n = self.lee(a + 2)
            dims = [self.w(a + 3 + 2 * i) for i in range(n)][::-1]
            assert n == len(ix) and all(0 <= i < d for i, d in zip(ix, dims)), (nombre, ix, dims)
            a += 3 + 2 * n + t * (ix[0] if n == 1 else ix[1] * dims[0] + ix[0])
        if t == 3:
            n = self.lee(a)
            return bytes([self.lee(self.w(a + 1))]) if n == 1 else self.lee(self.w(a + 1), n) if n else b""
        return self._saca(a, t)

    def matriz(self, nombre):
        """Una dimension: la lista. Dos: matriz[i][j], como la escribe el BASIC."""
        a, t = self._hueco(nombre, True)
        if a is None:
            return []
        n = self.lee(a + 2)
        dims = [self.w(a + 3 + 2 * i) for i in range(n)][::-1]
        p = a + 3 + 2 * n
        if n == 1:
            return [self._saca(p + t * i, t) for i in range(dims[0])]
        return [[self._saca(p + t * (j * dims[0] + i), t) for j in range(dims[1])] for i in range(dims[0])]

    def fija(self, nombre, i, j, v):
        """Cambia un dato de una matriz de enteros (para llegar antes a una situacion: se dice siempre que se hace)."""
        a, t = self._hueco(nombre, True)
        assert t == 2 and self.lee(a + 2) == 2
        self.pon(a + 7 + 2 * (j * self.w(a + 5) + i), *(v & 0xFFFF).to_bytes(2, "little"))

    def fija_variable(self, nombre, v):
        a, t = self._hueco(nombre)
        assert t == 2, nombre
        self.pon(a, *(v & 0xFFFF).to_bytes(2, "little"))

    # ------------------------------------------------------------ andar
    def _anda(self, n):
        k = self.d.corre(n)
        if self._mal.value >= 0:
            raise RuntimeError("desconocido %X en %04X" % (self._mal.value, self.z.pc))
        return k

    def corre(self, n):
        self._np.value = 0
        while n > 0:
            c = self.cuadro
            self._anda(1 if self.cada else n)
            n -= self.cuadro - c
            if self._orden.value >= 0 and self.al_pintar:
                self.al_pintar(self._orden.value)
            if self.cada and self.cuadro != c:
                self.cada(self)

    def hasta(self, *pcs, lineas=(), tope=60000):
        """Corre hasta ejecutar una de esas direcciones, o hasta que vaya a empezar una orden de una de esas lineas; devuelve cual."""
        for n in lineas:
            self.para_linea[n] = 1
        for i, p in enumerate(pcs):
            self._paradas[i] = p
        fin = self.cuadro + tope
        try:
            while self.cuadro < fin:
                self._np.value = len(pcs)
                c = self.cuadro
                self._anda(1 if self.cada else min(600, fin - c))
                if self.cada and self.cuadro != c:
                    self.cada(self)
                if self._parado.value > 0:
                    return self._parado.value
                if self._orden.value >= 0 and self.al_pintar:
                    self.al_pintar(self._orden.value)
                if self._linea.value >= 0:
                    return self._linea.value
        finally:
            self._np.value = 0
            for n in lineas:
                self.para_linea[n] = 0
        raise RuntimeError("no llega a %s %s; pc %04X, %s linea %d" % (["%04X" % p for p in pcs], lineas, self.z.pc, self.programa, self.linea))

    def letras(self):
        """Los bytes que se han escrito en la pantalla desde la ultima vez."""
        r = bytes(self._letras[:self._nle.value])
        self._nle.value = 0
        return r

    def espera(self, tope=60000, tambien=()):
        """Hasta que el programa este preguntando por una tecla. Devuelve (programa, linea)."""
        ls = {x for v in ESPERAS.values() for x in v} | set(tambien)
        while True:
            n = self.hasta(lineas=ls, tope=tope)
            p = self.programa
            if (self.z.h << 8 | self.z.l) != PRIMERA.get(p, {}).get(n):    # la linea acaba de empezar, no una orden de enmedio
                continue
            if (n in ESPERAS.get(p, ()) and self.w(0xF3F8) == self.w(0xF3FA)) or n in tambien:    # sin teclas por leer en la cola
                return p, n

    def tecla(self, *t):
        for i in range(16):
            self.teclas[i] = 255
        for k in t:
            f, b = TECLAS[k]
            self.teclas[f] &= ~(1 << b) & 255

    def toca(self, *t):
        """Aprieta y suelta: la tecla dura lo justo para que la BIOS la lea (mira el teclado una de cada tres interrupciones)."""
        self.tecla(*t)
        p = self.w(0xF3F8)
        for _ in range(12):
            self.corre(1)
            if self.w(0xF3F8) != p:
                break
        else:
            raise RuntimeError("la tecla %s no entra" % (t,))
        self.tecla()

    def mete(self, b):
        """Mete otro disco."""
        assert len(b) == 368640
        ct.memmove(self._disco, bytes(b), 368640)
        self.cambiado.value = 1

    def imagen(self):
        return bytes(self._disco)

    # ------------------------------------------------------------ lo que se ve y lo que se oye
    def puntos(self, x, y, an, al):
        """Los colores de un trozo de la VRAM, en SCREEN 7 (512 x 212, 4 bits)."""
        o = bytearray()
        for j in range(y, y + al):
            f = bytes(self.vram[j * 256:j * 256 + 256])
            o += bytes(f[i >> 1] >> (0 if i & 1 else 4) & 15 for i in range(x, x + an))
        return bytes(o)

    def cuadricula(self):
        """El mapa que hay en la VRAM, desde 0xF000."""
        return bytes(self.vram[0xF000:0xF000 + 1296])

    def mira(self):
        """Un cuadro pintado entero, sin que la partida avance."""
        g, c = self.guarda(), self._ciega.value
        self._ciega.value = 0
        fin = self.cuadro + 2
        while self.cuadro < fin:                                       # puede pararse por el camino en una orden vigilada
            self.d.corre(fin - self.cuadro)
        self._ciega.value = c
        foto = bytes(self.px)
        self.repon(g)
        ct.memmove(self.px, foto, len(foto))

    def foto(self):
        import numpy as np
        from PIL import Image
        self.mira()
        a = np.ctypeslib.as_array(self.px).reshape(212, 512)
        r = np.stack([a >> 3 & 7, a >> 6 & 7, a & 7], -1) * 255 // 7
        return Image.fromarray(r.astype(np.uint8))

    def sonidos(self):
        """[(ciclo, registro, valor)] escritos en el PSG desde la ultima vez."""
        r = [(self._sont[i], self._son[i] >> 8, self._son[i] & 255) for i in range(self._ns.value)]
        self._ns.value = 0
        return r

    def guarda(self):
        b = ct.create_string_buffer(self.d.estado(None, 0))
        self.d.estado(b, 0)
        return b

    def repon(self, g):
        self.d.estado(g, 1)
