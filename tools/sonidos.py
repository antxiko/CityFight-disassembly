#!/usr/bin/env python3
"""Lo unico que suena es el BEEP del BASIC: uno por tecla y por aviso, y uno por tiro cuando dispara el enemigo (linea 16225) y en el fuego
conjunto (40110). No hay PLAY ni SOUND en ningun programa. Es lo que el juego ejecutado escribe en el PSG, pasado a sonido por
tools/psg_sintesis.py.

    sonidos.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402
import partida as P  # noqa: E402
import psg_sintesis  # noqa: E402

# nombre: (tecla de la partida variada que lo provoca, linea desde la que se graba o None)
SUENAN = {"pitido": (3, None), "ataque_enemigo": (492, 16200), "fuego_conjunto": (426, 40000)}


def cuadros(s):
    """[[(registro, valor)] por cuadro]"""
    t0 = s[0][0]
    c = [[] for _ in range(((s[-1][0] - t0) & 0xFFFFFFFF) // M.CUADRO + 1)]
    for t, r, v in s:
        c[((t - t0) & 0xFFFFFFFF) // M.CUADRO].append((r, v))
    return c


def graba(nombre):
    k, linea = SUENAN[nombre]
    t = P.partidas()["variada"]["teclas"].split()
    g = P.Partida()
    g.juega(t[:k])
    m = g.m
    tecla, _, antes = t[k].partition("+")
    if antes:
        m.corre(int(antes))
        m.espera()
    m.sonidos()
    m.toca(P.LARGO.get(tecla, tecla))
    if linea is None:
        m.corre(20)
        s = m.sonidos()
    else:
        m.hasta(lineas=(linea,))
        m.sonidos()
        m.hasta(lineas=(16250, 40140))
        s = m.sonidos()
    return s


def main():
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    for n in SUENAN:
        s = graba(n)
        x = cuadros([y for y in s if y[1] < 14])
        print("%-16s %3d pitidos, %.1f s" % (n, sum(1 for _, r, v in s if r == 8 and v), len(x) / 60))
        psg_sintesis.a_mp3(psg_sintesis.sintetiza(x + [[(8, 0)]] + [[]] * 6), os.path.join(c, n + ".mp3"))


if __name__ == "__main__":
    main()
