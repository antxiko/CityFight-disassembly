#!/usr/bin/env python3
"""Los ficheros de datos del disco.

    DIBUJO (TITLE-1, TITLE-2, LOGO.DAT, FONT.DAT, *.MAP): lo que guarda COPY: ancho y alto (dos bytes cada uno) y los puntos seguidos, dos por
        byte, el de la izquierda en los cuatro bits altos. Las filas no se rellenan: con ancho impar, una fila empieza a mitad de byte.
    MAPA (MAPn.DAT, INI.DAT): lo que guarda BSAVE ,S: siete bytes de cabecera (0xFE, 0xF000, 0xF510, 0xF000) y 36 filas de 36 terrenos, de 1 a
        5. Detras va un byte mas (0x55), que se guarda sin querer: la orden dice hasta 0xF510 y el mapa acaba en 0xF50F.
    MAPTITLE: en letra: cuantos mapas hay y, para diez huecos, el nombre y la casilla del cuartel enemigo.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402

LADO = 36
TERRENOS = {1: ("llano", "plain"), 2: ("bosque", "woods"), 3: ("rio", "river"), 4: ("carretera", "road"), 5: ("edificio", "building")}
COLOR = {1: 1, 2: 2, 3: 7, 4: 6, 5: 13}                                # el de cada terreno en el plano: AUTOEXEC, linea 90
MAPAS = range(1, 9)


def dibujo(nombre):
    """(ancho, alto, puntos)"""
    b = D.lee(nombre)
    an, al = b[0] | b[1] << 8, b[2] | b[3] << 8
    p = bytearray()
    for x in b[4:]:
        p += bytes((x >> 4, x & 15))
    assert len(b) - 4 == (an * al + 1) // 2, nombre
    return an, al, bytes(p[:an * al])


def mapa(n):
    """Las 1296 casillas del mapa n (0: el vacio del editor)."""
    b = D.lee("MAP%d.DAT" % n if n else "INI.DAT")
    assert b[:7] == bytes.fromhex("fe00f010f500f0") and len(b) == 7 + LADO * LADO + 1
    return b[7:7 + LADO * LADO]


def plano(c, carretera=6):
    """El plano de 121 x 84 que pinta el editor (lineas 12000 a 12140 y 14020 a 14040): rayas azules cada tres casillas y 3 x 2 puntos cada
    casilla. Los ocho del disco son iguales punto por punto menos en la carretera, que es del rojo 8 y no del 6."""
    an, al = 121, 84
    p = bytearray([1]) * (an * al)
    for k in range(13):
        for y in range(al):
            p[y * an + k * 10] = 4
        if k * 7 < al:
            p[k * 7 * an:k * 7 * an + an] = bytes([4]) * an
    for i, t in enumerate(c):
        x, y = i % LADO, i // LADO
        x, y = x // 3 * 10 + 1 + x % 3 * 3, y // 3 * 7 + 1 + y % 3 * 2
        for j in range(2):
            p[(y + j) * an + x:(y + j) * an + x + 3] = bytes([carretera if t == 4 else COLOR[t]]) * 3
    return an, al, bytes(p)


def terreno(t):
    """El dibujo de 16 x 12 del terreno t."""
    an, _, p = dibujo("FONT.DAT")
    return b"".join(p[j * an + 16 * (t - 1):j * an + 16 * t] for j in range(12))


def mapa_grande(c):
    """El mapa entero, con los dibujos de la ventana: 576 x 432."""
    an = LADO * 16
    p = bytearray(an * LADO * 12)
    ts = {t: terreno(t) for t in TERRENOS}
    for i, t in enumerate(c):
        x, y = i % LADO * 16, i // LADO * 12
        for j in range(12):
            p[(y + j) * an + x:(y + j) * an + x + 16] = ts[t][16 * j:16 * j + 16]
    return an, LADO * 12, bytes(p)


if __name__ == "__main__":
    import textos
    sys.stdout.reconfigure(encoding="utf-8")
    n, v = textos.maptitle()
    for k in MAPAS:
        c = mapa(k)
        an, al, p = dibujo("MAP%d.MAP" % k)
        print(k, v[k - 1], {TERRENOS[t][0]: c.count(t) for t in TERRENOS}, "bajo el cuartel:", TERRENOS[c[(v[k - 1][2] - 1) * 36 + v[k - 1][1] - 1]][0],
              "; plano: %d puntos distintos" % sum(a != b for a, b in zip(p, plano(c, 8)[2])))
