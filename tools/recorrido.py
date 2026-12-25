#!/usr/bin/env python3
"""Lo que las partidas no pisan: el editor entero, los avisos de disco, la ayuda, SAMPLE y las pruebas. Las teclas salen del listado. Al final junta
lo ejecutado aqui con lo de las partidas (work/ordenes_*.json, de tools/coteja.py) y dice que lineas del BASIC no se han ejecutado nunca.

    recorrido.py
"""
import glob
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic as B  # noqa: E402
import coteja  # noqa: E402
import escenas  # noqa: E402
import maquina as M  # noqa: E402
import pruebas  # noqa: E402

HECHO = {p: set() for p in B.PROGRAMAS}


def junta(d=None):
    for p, v in (d or coteja.ejecutadas(M.Maquina.ultima)).items():
        HECHO[p] |= set(v)


def editor():
    """Todas las teclas del editor, un cuartel fuera del mapa, otro en el rio, y la partida con el mapa recien hecho."""
    g = coteja.Cotejada()
    g.juega("x 2 x < ^ s z a w > v 3 z z z z z s s s s s > v 2 4 1 5 = x n")          # n: vuelve a empezar
    g.juega("2 3 = y x 0 0 = 0 0 = x")                                                # 0,0: pita y pregunta otra vez
    g.juega("y 0 1 = 0 1 =")                                                          # en el rio: pita y vuelve a pedirlo
    g.juega("0 2 = 0")
    g.pulsa("2")
    m = g.m
    m.toca("return")
    m.corre(1200)
    m.toca("return")                                                                   # sin nombre: lo pide otra vez
    m.corre(60)
    for c in "abcdefghijklmnopqrstu":                                                  # 21 letras: tampoco
        m.toca(c), m.corre(4)
    m.toca("return"), m.corre(60)
    m.toca("a"), m.corre(4)
    m.toca("return")
    g.w.texto(b"\r\n")
    g.compara = False                                                                  # lo tecleado en el INPUT no lo pinta el BASIC
    g.para()
    g.compara = True
    g.pulsa("x")
    g.pulsa("y")
    assert g.pregunta == ("INI", 60622), g.pregunta
    ultimo = (m.lee(0xDD2E), m.lee(0xDD2F), m.lee(0xDD30))
    g.juega("x n x l x 1 x 3")
    assert not g.mal, g.mal
    return ultimo, g.n


def eleccion():
    g = coteja.Cotejada()
    g.juega("1 x 3 x n 4 m 1 0 y y h 5 2 > ^ ^ < v x / x a l = 0")
    assert not g.mal, g.mal
    return g.n


def ayuda():
    """La ayuda del modo trampas, con todos los enemigos; y del final, de vuelta al titulo."""
    g = escenas.gif_ayuda()
    junta()
    p = pruebas.empieza()
    pruebas.cuartel()
    p.pulsa("x")
    pruebas._g.clear()
    return g.mal, p.pregunta


def disco_nuevo_ya_usado():
    """Con diez mapas, meter un disco que ya tiene MAPTITLE: pregunta si se borra."""
    g = coteja.Cotejada(M.Maquina(pruebas.con_maptitle(10)))
    g.juega("2 x = x n 2 = y")
    return g.pregunta, g.w.distintos()


def faltan_ficheros():
    r = []
    for n, k in (("MAPTITLE", "1 x"), ("INI", "1 0 y x")):
        g = coteja.Cotejada(M.Maquina(escenas.D_lee_sin(n)))
        g.juega(k)
        r.append(g.pregunta)
        g.m.mete(M.D.abre().b)
        g.pulsa("=")
        r.append(g.pregunta)
        junta()
    return r


def sample():
    """SAMPLE no lo llama nadie: se arranca a mano, tecleando la orden en el BASIC. CTRL+STOP si funciona aqui."""
    m = M.Maquina(escenas.D_lee_sin("AUTOEXEC.BAS"))
    w = coteja.pintor.Pintor(m)
    m.corre(900)
    for c in "run":
        m.toca(c), m.corre(4)
    m.toca("shift", "2"), m.corre(4)                                                   # las comillas, en el teclado japones
    for c in "sample":
        m.toca(c), m.corre(4)
    m.toca("return")
    m.espera()
    w.suelta()
    return m.programa, w.distintos(), w


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    for f in (editor, eleccion, ayuda, disco_nuevo_ya_usado, faltan_ficheros, sample):
        r = f()
        junta()
        print(f.__name__, r[:2] if isinstance(r, tuple) else r, flush=True)
    for f in pruebas.PRUEBAS:
        r = f() if f.__name__ != "mando" else f(8)
        junta()
        print(f.__name__, "hecha", flush=True)
    for f in glob.glob(os.path.join(M.RAIZ, "work", "ordenes_*.json")):
        with open(f, encoding="utf-8") as g:
            junta(json.load(g))
    r = {}
    for p in B.PROGRAMAS:
        n = [x[1] for x in B.lineas(B.leido(p))[0]]
        r[p] = [x for x in n if x not in HECHO[p]]
        print("%-12s %3d lineas ejecutadas de %3d; las otras: %s" % (p, len(n) - len(r[p]), len(n), r[p]))
    with open(os.path.join(M.RAIZ, "tools", "sin_ejecutar.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(r, f, indent=1)


if __name__ == "__main__":
    main()
