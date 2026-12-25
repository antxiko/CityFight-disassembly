#!/usr/bin/env python3
"""Los GIF y las pantallas: trozos de partida, jugados con las teclas. Cada imagen la dibuja tools/pintor.py con las ordenes y los ficheros del
disco; el juego ejecutado en tools/maquina.py da el momento, y en cada pregunta se comprueba que las dos pantallas son iguales. Lo unico que no
es del juego es el rato que se deja cada pregunta en la pantalla antes de la tecla.

    escenas.py CARPETA [nombre ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import coteja  # noqa: E402
import maquina as M  # noqa: E402
import partida as P  # noqa: E402
import pruebas  # noqa: E402
import vdp  # noqa: E402

HZ = 3579545.0


class Grabada(coteja.Cotejada):
    """Una partida que, mientras graba, apunta cada cambio de la pantalla y su momento."""

    def __init__(self, m=None):
        self.graba, self.fotos, self.extra, self.pausa = False, [], 0.0, 0.7
        super().__init__(m, compara=False)
        self.w.al_cambiar = self.cambia

    def cambia(self, t):
        if self.graba:
            self.fotos.append((t / HZ + self.extra, self.w.imagen()))

    def para(self):
        r = super().para()
        if self.graba:
            self.compara = True
            self.cambia(self.m.reloj)
        return r

    def pulsa(self, k, antes=0):
        if self.graba:
            self.extra += self.pausa
        return super().pulsa(k, antes)

    def empieza_a_grabar(self, pausa=0.7):
        self.graba, self.compara, self.pausa = True, True, pausa
        self.cambia(self.m.reloj)

    tope = 4000                                                        # lo mas que se deja quieta una imagen, en milisegundos

    def guarda_gif(self, ruta, cola=2.5, paso=0.06):
        """Junta lo que cae en el mismo suspiro."""
        assert not self.mal, (ruta, self.mal)
        o = []
        for t, im in self.fotos:
            if o and t - o[-1][0] < paso:
                o[-1] = (o[-1][0], im)
            else:
                o.append((t, im))
        g = vdp.Gif(1000.0)
        for (t, im), (t2, _) in zip(o, o[1:] + [(o[-1][0] + cola, None)]):
            g.pon(im.resize((im.width, im.height * 2), 0), t2 - t)
        g.guarda(ruta, tope_ms=self.tope)
        return len(g), sum(min(d, self.tope or d) for d in g.durs) / 1000, self.n


VARIADA, GENIO = "variada", "genio"
# nombre: (partida, primera tecla que se ve pulsar, ultima, pausa)
TROZOS = {
    "gif_eleccion": (VARIADA, 0, 2, 1.0),
    "gif_preguntas": (VARIADA, 3, 6, 1.0),
    "gif_fuego": (VARIADA, 171, 191, .35),
    "gif_buscar": (VARIADA, 1222, 1229, .8),
    "gif_mina": (VARIADA, 1108, 1110, .8),
    "gif_asalto": (VARIADA, 1447, 1451, .8),
    "gif_nos_disparan": (VARIADA, 491, 492, .8),
    "gif_aniquilado": (VARIADA, 1148, 1150, .8),
    "gif_en_pie": (VARIADA, 1199, 1200, .8),
    "gif_victoria": ("mapa_8", -4, None, .8),
    "gif_genio": (GENIO, -3, None, .8),
    "gif_derrota": ("pierde", -2, None, .8),
}


def trozo(nombre):
    n, a, z, pausa = TROZOS[nombre]
    t = P.partidas()[n]["teclas"].split()
    a = a if a >= 0 else len(t) + a
    z = len(t) if z is None else z + 1
    g = Grabada()
    g.juega(t[:a])
    g.empieza_a_grabar(pausa)
    g.juega(t[a:z])
    return g


def gif_titulo():
    """Desde que arranca el programa hasta el menu: se carga TITLE-1, se ve; y mientras, entra TITLE-2."""
    m = M.Maquina()
    w = coteja.pintor.Pintor(m)
    g = Grabada.__new__(Grabada)
    g.m, g.w, g.n, g.mal, g.compara, g.graba, g.fotos, g.extra, g.pausa = m, w, 0, [], True, True, [], 0.0, 0
    g.teclas, g.texto, g.pregunta, g.diario, g.al_parar = [], "", None, [], None
    w.al_cambiar = g.cambia
    coteja.Cotejada.para(g)
    g.cambia(m.reloj)
    k = next(i for i, (_, im) in enumerate(g.fotos) if len(im.getcolors()) > 3)    # el primer dibujo; lo de antes es la carga, en negro
    g.fotos = [(g.fotos[k][0] - 1, g.fotos[k - 1][1])] + g.fotos[k:]
    return g


def gif_ordenes():
    """Las ordenes: el punto del pelotón parpadea en el plano, y los cursores mueven la ventana."""
    g = Grabada()
    g.juega("1 0 y y l 1 1")
    g.empieza_a_grabar(0)
    for k in "3+90 3+70 ^+60 ^+40 ^+40 <+40 <+40 1+60 4+60".split():
        g.juega([k])
    return g


def gif_ayuda():
    """La ayuda del modo trampas: todos los enemigos en azul, y el pelotón que se elige parpadea."""
    g = Grabada()
    g.juega("1 0 y y l 3 1")
    g.empieza_a_grabar(0)
    for k in "/+60 k+90 b+90 =+90".split():
        g.juega([k])
    return g


def gif_mover():
    g = Grabada()
    g.juega("1 0 y y l 1 1 3 3 3 0 0 0 0 0 0 0 0 0")
    g.empieza_a_grabar(.6)
    g.juega("b 7 n b 7 n c 8 n a 8 n")
    return g


def gif_paracaidas():
    """Paracaidistas en el mapa de los canales: el que cae al rio se vuelve a tirar, con un hombre menos o sin el."""
    g = Grabada()
    g.juega("1 3 y y l 1")
    g.empieza_a_grabar(1)
    g.juega("2+20")
    return g


def gif_editor():
    """Un mapa hecho con las teclas: un rio con su puente, bosque, edificios; se guarda, se le pone nombre y sale en la lista."""
    g = Grabada()
    g.juega("2")
    g.empieza_a_grabar(.12)
    g.juega("5 > 5 v 5 < 5 v v 3 > 3 > 4 > 3 > 3 v 2 > 2 s z 5 ^ 5 a")
    g.pausa = .9
    g.juega("= y 0 2 = 0")
    g.pulsa("2")
    m = g.m
    m.toca("return")
    m.corre(1200)                                                      # graba el mapa y se queda en el INPUT del nombre
    assert m.linea == 17200, m.linea
    g.w.suelta()
    for c in "prueba":
        g.extra += .25
        m.toca(c)
        m.corre(6)
        g.w.texto(c.encode())                                          # aqui no se compara: el INPUT ensenia ademas su cursor
        g.cambia(m.reloj)
    g.extra += .8
    m.toca("return")
    g.w.texto(b"\r\n")
    g.para()
    g.pausa = 1.2
    g.pulsa("n")
    g.pulsa("1")
    return g


HECHOS = {f.__name__: f for f in (gif_titulo, gif_ordenes, gif_ayuda, gif_mover, gif_paracaidas, gif_editor)}


# ---------------------------------------------------------------- las pantallas fijas
def pantallas():
    r = {}

    def foto(g, nombre):
        assert g.w.distintos() == 0, nombre
        im = g.w.imagen()
        r["pantalla_" + nombre] = im.resize((im.width, im.height * 2), 0)

    def juega(teclas, nombres, m=None):
        """nombres: {cuantas teclas van: nombre de la pantalla}"""
        g = coteja.Cotejada(m)
        for i, k in enumerate([None] + teclas.split()):
            if k:
                g.juega([k])
            if i in nombres:
                foto(g, nombres[i])
        assert not g.mal, (teclas[:40], g.mal)
        return g

    juega("1 0 y y l 1 1 /", {0: "menu", 1: "mapas", 2: "mapa_elegido", 3: "pregunta_1", 4: "pregunta_2", 5: "pregunta_3", 6: "pregunta_4", 7: "ordenes", 8: "ayuda"})
    juega("2 2 > 2 v 3 =", {1: "editor", 7: "editor_guardar"})
    t = P.partidas()["variada"]["teclas"].split()
    juega(" ".join(t[:1452]), {80: "disparar", 1109: "moverse", 1225: "buscar", 1451: "asalto_se_suman"})
    b = D_lee_sin("MAPTITLE")
    juega("1", {1: "sin_mapas"}, M.Maquina(b))
    juega("1 0 y", {3: "sin_programa"}, M.Maquina(D_lee_sin("INI")))
    juega("2", {1: "disco_lleno"}, M.Maquina(pruebas.con_maptitle(10)))
    m = M.Maquina()
    g = coteja.Cotejada(m)
    m.protegido.value = 1
    g.pulsa("2")
    foto(g, "protegido")
    r.update(finales())
    return r


def D_lee_sin(nombre):
    """Nuestro disco sin uno de sus ficheros: su ficha, marcada como borrada."""
    import disco as D
    b = bytearray(D.abre().b)
    a, _, z = nombre.partition(".")
    e = next(i for i in range(D.RAIZ_DIR, D.DATOS, 32) if b[i:i + 11] == (a.ljust(8) + z.ljust(3)).encode())
    b[e] = 0xE5
    return bytes(b)


# como acabo, los pelotones propios deshechos y los enemigos deshechos, para que salga cada frase
NOTAS = [("mas_de_1200", 1, 0, 3), ("mas_de_700", 1, 0, 0), ("mas_de_200", 1, 5, 0), ("mas_de_-200", 1, 10, 0), ("menos", 2, 0, 0)]


def finales():
    """Las diez pantallas del resultado. Se cambia la memoria (los hombres de cada pelotón y la casilla del B y del comandante) y se acaba con las
    teclas: el B entra en el cuartel, o el comandante se va por abajo."""
    r = {}
    for modo, ff in (("h", "combate"), ("l", "trampas")):
        for nombre, mf, propios, enemigos in NOTAS:
            g = coteja.Cotejada()
            g.juega("1 0 y n %s 1 1 3 3 0 0 0 0 0 0 0 0 0 0" % modo)
            m = g.m
            for i in range(m.valor("FM") + 1):
                m.fija("B", i, 8, 2)                                   # el enemigo ya ha actuado
            for i in range(2, propios + 2):
                m.fija("A", i, 4, 0)
            for i in range(1, enemigos + 1):
                m.fija("B", i, 4, 0)
            x, y = (m.valor("MX"), m.valor("MY") + 1) if mf == 1 else (31, 36)
            m.fija("A", 0, 5, x), m.fija("A", 0, 6, y), m.fija("A", 1, 5, x), m.fija("A", 1, 6, y)
            g.compara = False
            g.juega("b 8" if mf == 1 else "a 2 y")
            if g.pregunta[0] == "MAIN":
                g.pulsa("@")
            assert g.pregunta[0] == "END" and g.w.distintos() == 0, (nombre, g.pregunta)
            im = g.w.imagen()
            r["final_%s_%s" % (ff, nombre.replace("-", "menos_"))] = im.resize((im.width, im.height * 2), 0)
            print("   ", ff, nombre, m.valor("SC"), g.texto[-120:], flush=True)
    return r


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    for n in sys.argv[2:] or list(HECHOS) + list(TROZOS):
        g = HECHOS[n]() if n in HECHOS else trozo(n)
        ruta = os.path.join(c, n + ".gif")
        k, s, v = g.guarda_gif(ruta)
        print("%-20s %4d imagenes, %5.1f s, %5d KB; %d pantallas cotejadas" % (n, k, s, os.path.getsize(ruta) // 1024, v), flush=True)


if __name__ == "__main__":
    main()
