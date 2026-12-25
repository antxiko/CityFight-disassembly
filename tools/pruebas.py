#!/usr/bin/env python3
"""Los secretos y los fallos del juego, comprobados ejecutandolo (tools/maquina.py). Se llega con las teclas; cuando ademas se cambia un dato
de la memoria para no esperar a que salga solo, se dice.

    pruebas.py [nombre ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import maquina as M  # noqa: E402
import partida as P  # noqa: E402

_g = {}


def empieza(mapa=1, tiro="n", modo="l", nivel=1, entrada=1):
    """Una partida en su primera pregunta: las ordenes del turno 1."""
    k = (mapa, tiro, modo, nivel, entrada)
    if "p" not in _g:
        _g["p"] = P.Partida()
        _g["cero"] = _g["p"].guarda()
    p = _g["p"]
    if k not in _g:
        p.repon(_g["cero"])
        p.juega("1 %d y %s %s %d %d" % (mapa - 1, tiro, modo, nivel, entrada))
        _g[k] = p.guarda()
    p.repon(_g[k])
    return p


def aparta(m, menos=()):
    """Deja a los enemigos lejos y clavados (cambia la memoria): asi no estorban."""
    for i in range(m.valor("FM") + 1):
        if i not in menos:
            m.fija("B", i, 2, 2)


def ordena(p, **o):
    """Las ordenes del turno: ordena(p, A=3, K=4); el resto, ninguna (y si no hay ninguna, el turno se va solo). Se queda en la pregunta de a quien se manda, o en el turno siguiente."""
    while p.pregunta == ("MAIN", 1130):
        i = p.m.valor("I")
        p.pulsa(str(o.get(chr(65 + i), 0)))
        if i == 11:
            break
    return p


def fuego_conjunto():
    """Al encontrar a un enemigo, los demas le tiran... a la casilla del numero de recuadro. Se cambia la memoria: un enemigo delante, y otro en
    la casilla que sale del fallo."""
    p = empieza()
    m = p.m
    aparta(m)
    # el que busca, en 32,34; el enemigo 1, en 31,31, recuadro 11,11; y el enemigo 2, en la casilla 11,11
    m.fija("B", 1, 5, 31), m.fija("B", 1, 6, 31), m.fija("B", 1, 9, 1), m.fija("B", 2, 5, 11), m.fija("B", 2, 6, 11)
    ordena(p, B=1, K=4, L=4)
    p.pulsa("b")
    assert p.pregunta[1] == 20110
    p.pulsa("^")
    p.pulsa("=")
    t = [p.texto]
    while p.pregunta[1] == 11130:
        p.pulsa("y")
        t.append(p.texto)
    return m.crudo("B", 1, 4), m.crudo("B", 2, 4), [x for x in t if x]


def arrastre():
    """BP no se pone a cero al asaltar: cada asalto suma los tiros de todos los anteriores, tambien los que se hacen a una casilla vacia."""
    p = empieza()
    aparta(p.m)
    r = []
    for t in range(3):
        ordena(p, B=3, C=3, D=3, J=3)
        for k in "bcdj":
            p.pulsa(k)
            p.pulsa("8" if t % 2 == 0 else "2")
            p.pulsa("y")
            while p.pregunta[1] == 35050:
                p.pulsa("n")
            r.append(p.m.valor("BP"))
        p.pulsa("@")
        while p.pregunta[1] == 5050:
            p.pulsa("n")
    return r


def se_borra_solo():
    """Un enemigo del 6 al 11 que va a por el pelotón propio de su mismo numero se junta consigo mismo. Se cambia la memoria: su orden."""
    r = []
    for objetivo in (6, 7):
        p = empieza(nivel=1)
        m = p.m
        aparta(m, menos=(6,))
        ordena(p, B=3)
        m.fija("B", 6, 3, 3), m.fija("B", 6, 0, -10 * (objetivo + 1))
        antes = m.crudo("B", 6, 4)
        p.pulsa("@")
        r.append((objetivo, antes, m.crudo("B", 6, 4)))
    return r


def municion_negativa(turnos=4):
    """Con una carga, dos ataques del enemigo la dejan en -1, y ya no se repone. Se cambia la memoria: la carga (0) y un ataque de asalto."""
    p = empieza()
    m = p.m
    aparta(m)
    m.fija("A", 1, 1, 0)
    r = [m.crudo("A", 1, 1)]
    ordena(p, B=3)
    p.pulsa("b"), p.pulsa("8"), p.pulsa("y")
    while p.pregunta[1] == 35050:
        p.pulsa("n")
    r.append(m.crudo("A", 1, 1))
    m.fija("A", 2, 1, 0)                                               # el C, con cero justos: a ese si se le repone
    for _ in range(turnos):
        p.pulsa("@") if p.pregunta[1] == 10100 else None
        while p.pregunta[1] == 5050:
            p.pulsa("n")
        r.append((m.crudo("A", 1, 1), m.crudo("A", 2, 1)))
        ordena(p)
    return r


def cuelgue():
    """Sin cargas, decir que si se dispara no tiene salida. Se cambia la memoria: la carga del pelotón B, a 0, con su orden ya dada."""
    p = empieza()
    m = p.m
    aparta(m)
    ordena(p, B=4)
    m.fija("A", 1, 1, 0)
    p.pulsa("b")
    assert p.pregunta[1] == 30810
    p.pulsa("y")
    t = p.texto
    r = []
    for k in "1 2 3 0 4 n y @ = /".split():
        p.pulsa(k)
        r.append(p.pregunta[1])
    m.tecla("ctrl", "stop")
    m.corre(60)
    m.tecla()
    p.pulsa("1")
    r.append(p.pregunta[1])
    return t, set(r)


def linea_de_tiro():
    """En la misma fila, la comprobacion mira siempre a la derecha. Se pregunta a la rutina de verdad (50100), con LD = 2, en el mapa 1."""
    p = empieza(tiro="y")
    m = p.m
    c = m.cuadricula()
    ordena(p, B=4)
    r = {}
    g = p.guarda()
    # la fila 8 del mapa 1: edificios en las columnas 10 a 13 y 19 a 21; lo demas, llano
    for nombre, (x, y), (z, w) in (("a la derecha, con edificios por medio", (18, 8), (22, 8)), ("a la izquierda, con edificios por medio", (22, 8), (18, 8)),
                                   ("a la derecha, sin nada por medio", (14, 8), (18, 8)), ("a la izquierda, sin nada por medio", (18, 8), (14, 8))):
        p.repon(g)
        m.fija("A", 1, 5, x), m.fija("A", 1, 6, y), m.fija("A", 0, 5, x), m.fija("A", 0, 6, y)
        p.pulsa("b"), p.pulsa("y"), p.pulsa("1")
        for k in "%02d= %02d=" % (z, w):
            if k != " ":
                p.pulsa(k)
        r[nombre] = (bytes(c[(y - 1) * 36 + min(x, z):(y - 1) * 36 + max(x, z) - 1]).hex(), "タテモノニ" in p.texto)
    return r


def aviso_que_no_sale():
    """La linea 4030 (una de cada dos veces no llega la municion) no se ejecuta: A(I,1) es siempre 0 al llegar a la 4020."""
    p = empieza()
    m = p.m
    aparta(m)
    a = {n: P.M.PRIMERA["MAIN"][n] for n in (4020, 4030, 4040, 4300)}
    antes = {n: m.ordenes[2][x] for n, x in a.items()}
    for _ in range(6):
        for i in range(1, 12):
            m.fija("A", i, 1, 0)
        ordena(p)
        p.pulsa("@") if p.pregunta[1] == 10100 else None
    return {n: m.ordenes[2][x] - antes[n] for n, x in a.items()}


def mando(veces=120):
    """Cuantas ordenes llegan con el comandante cerca, lejos y muerto. Se cambia la memoria: donde esta el."""
    r = {}
    for nombre, x, y, vive in (("cerca", 31, 33, 1), ("lejos", 10, 10, 1), ("lejos pero en la misma columna", 32, 2, 1), ("muerto", 31, 33, 0)):
        p = empieza()
        m = p.m
        aparta(m)
        m.fija("A", 0, 5, x), m.fija("A", 0, 6, y), m.fija("A", 0, 4, vive)
        ordena(p, B=3)
        g = p.guarda()
        no = 0
        for i in range(veces):
            p.repon(g)
            m.corre(1 + i * 3)
            m.espera()
            p.pulsa("b")
            no += "トウタツセズ" in p.texto
        r[nombre] = no / veces
    return r


def cuartel():
    """Se toma el cuartel con puntos por gastar: MP no baja a cero y la partida sigue preguntando. Se cambia la memoria: la casilla del B."""
    p = empieza()
    m = p.m
    aparta(m)
    ordena(p, B=3, C=3, D=3)
    m.fija("A", 1, 5, m.valor("MX")), m.fija("A", 1, 6, m.valor("MY") + 1)
    m.fija("A", 0, 5, m.valor("MX")), m.fija("A", 0, 6, m.valor("MY") + 1)
    p.pulsa("b"), p.pulsa("8")
    r = [p.texto, m.valor("MF"), m.valor("MP"), m.valor("TP"), p.pregunta]
    p.pulsa("@")
    return r + [p.pregunta[0], p.texto]


def minas():
    """La misma mina, pisada dos veces. Se cambia la memoria: la casilla del B y del comandante, y el primer viaje entra andando."""
    p = empieza(modo="h")
    m = p.m
    aparta(m)
    c = m.cuadricula()
    libre = lambda x, y: 0 < x < 37 and 0 < y < 37 and c[(y - 1) * 36 + x - 1] != 3                            # noqa: E731
    f = [tuple(x) for x in m.matriz("F")]
    x, y = next(q for q in f if libre(*q) and libre(q[0], q[1] + 1) and (q[0], q[1] + 1) not in f and q != (m.valor("MX"), m.valor("MY")))
    r = []
    ordena(p, B=3, C=3)
    for k, i in (("b", 1), ("c", 2)):
        m.fija("A", i, 5, x), m.fija("A", i, 6, y + 1), m.fija("A", 0, 5, x), m.fija("A", 0, 6, y + 1)
        p.pulsa(k), p.pulsa("8")
        r.append(("ジライダ" in p.texto, m.crudo("A", i, 4)))
    return (x, y), r


def baja_de_regalo(veces=40):
    """Con cero bajas en el recuento tambien puede caer uno. Se cambia la memoria: un enemigo sin municion y un asalto."""
    p = empieza()
    m = p.m
    aparta(m)
    ordena(p, B=3)
    m.fija("B", 1, 5, 32), m.fija("B", 1, 6, 33), m.fija("B", 1, 1, 0)
    p.pulsa("b"), p.pulsa("8")
    assert p.pregunta[1] == 25430
    g = p.guarda()
    r = []
    for i in range(veces):
        p.repon(g)
        m.corre(1 + 2 * i)
        m.espera()
        p.pulsa("y")
        while p.pregunta[1] == 35050:
            p.pulsa("n")
        t = p.texto
        k = t.index("ミカタ=")
        r.append((int(t[k + 4:k + 6]), 5 - m.crudo("A", 1, 4)))
    return sum(q > d for d, q in r), len(r), sorted(set(r))


def misma_casilla():
    """Dos propios y un enemigo en la misma casilla al acabar el turno: en el siguiente, disparar es luchar a bocajarro, y el otro se puede sumar.
    BP tampoco se pone a cero aqui: con un asalto antes a una casilla vacia, el D aporta sus 15 tiros. Se cambia la memoria: las casillas."""
    r = []
    for antes in (False, True):
        p = empieza(modo="h")
        m = p.m
        aparta(m)
        ordena(p, D=3)
        if antes:
            p.juega("d 8 y")
        for k, i in (("A", 1), ("A", 2), ("B", 1)):
            m.fija(k, i, 5, 32), m.fija(k, i, 6, 32)
        p.pulsa("@")
        t = p.texto
        ordena(p, B=4, C=4)
        m.fija("B", 1, 2, 2)
        p.pulsa("b")
        assert p.pregunta[1] == 30135, p.pregunta
        p.pulsa("x"), p.pulsa("y")
        r.append((antes, m.valor("BP"), "オナジスクェア" in t, "ノ タタカイ" in p.texto))
    return r


def retirada():
    """El comandante sale por abajo: se acaba la partida."""
    p = empieza()
    aparta(p.m)
    ordena(p, A=3)
    r = []
    while p.pregunta[0] == "MAIN":
        q = p.pregunta[1]
        p.pulsa({10100: "a", 25100: "2", 25430: "n", 26010: "y", 1130: "3" if p.m.valor("I") == 0 else "0", 5050: "n"}.get(q))
        if p.pregunta[1] == 10100 and p.m.valor("MP") and (p.m.crudo("A", 0, 8) > 1 or p.m.crudo("A", 0, 4) == 0):
            p.pulsa("@")
        r.append(p.texto)
    return p.texto, p.m.valor("SC")


def disco_en_blanco():
    """Un disco recien formateado, vacio."""
    b = bytearray(D.abre().b)
    b[0x200:0x1800] = bytes(0x1600)
    for f in (0x200, 0x600):
        b[f:f + 3] = b"\xf8\xff\xff"
    b[0x1800:] = b"\xe5" * (len(b) - 0x1800)
    return bytes(b)


def con_maptitle(n):
    """Nuestro disco con otro numero de mapas en MAPTITLE."""
    d = D.abre()
    b = bytearray(d.b)
    c = next(x for x in d.fichas if x[0] == "MAPTITLE")[2][0]
    q = D.DATOS + (c - 2) * D.TROZO
    assert b[q:q + 3] == b" 8 " and n < 10 or n == 10
    if n == 10:
        largo = next(x for x in d.fichas if x[0] == "MAPTITLE")[1]
        b[q:q + largo + 1] = b" 10" + b[q + 2:q + largo]
        e = next(i for i in range(D.RAIZ_DIR, D.DATOS, 32) if b[i:i + 11] == b"MAPTITLE   ")
        b[e + 28:e + 32] = (largo + 1).to_bytes(4, "little")
    return bytes(b)


def otro_disco():
    """El editor con diez mapas pide un disco nuevo; y con el disco nuevo se para: no lleva INI.DAT (linea 12500)."""
    m = M.Maquina(con_maptitle(10))
    p = P.Partida(m)
    p.pulsa("2")
    t = p.texto
    m.mete(disco_en_blanco())
    m.toca("return")
    m.corre(3000)
    from basic import junta, letras
    s = junta(letras(bytes(c for c in m.letras() if c >= 32)))
    _g.clear()
    return t, s[-60:], sorted(n for n, _, _, _ in D.Disco(m.imagen()).fichas)


def cuartel_fuera():
    """El editor acepta un cuartel en X = 0, Y = 5: AND donde hace falta OR (linea 15505)."""
    p = empieza()
    p.repon(_g["cero"])
    p.juega("2 =")
    p.pulsa("y")
    r = []
    for x, y in (("00", "00"), ("37", "05"), ("00", "05")):
        if p.pregunta[1] == 15020:
            p.pulsa("y")
        for k in x + "=" + y:
            p.pulsa(k)
        p.m.toca("return")
        p.m.corre(400)
        r.append(((x, y), p.m.linea in (17200, 16040, 16140) or "17200" in str(p.m.linea), p.m.linea))
        if p.m.linea == 17200:
            break
        p.para()
    _g.clear()
    return r


def protegido():
    p = empieza()
    p.repon(_g["cero"])
    p.m.protegido.value = 1
    p.pulsa("2")
    t = p.texto
    p.m.protegido.value = 0
    p.pulsa("=")
    r = t, p.pregunta
    _g.clear()
    return r


PRUEBAS = [fuego_conjunto, arrastre, se_borra_solo, municion_negativa, cuelgue, linea_de_tiro, aviso_que_no_sale, mando, cuartel, minas, baja_de_regalo, misma_casilla,
           retirada, protegido, cuartel_fuera, otro_disco]


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    for f in PRUEBAS:
        if not sys.argv[1:] or f.__name__ in sys.argv[1:]:
            print("%s\n   %s" % (f.__name__, f()), flush=True)


if __name__ == "__main__":
    main()
