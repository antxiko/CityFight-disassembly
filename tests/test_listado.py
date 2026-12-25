"""Lo que se puede comprobar leyendo el disco, sin emulador, numpy ni PIL. Hace falta haber hecho `make listado`."""
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import flujo as F  # noqa: E402
import formatos as X  # noqa: E402
import programa as P  # noqa: E402
import textos as T  # noqa: E402


def linea(p, n):
    return next(B.texto(b) for _, k, b in P.lineas(p) if k == n)


class Disco(unittest.TestCase):
    d = D.abre()

    def test_ficheros(self):
        self.assertEqual((len(self.d.b), len(self.d.fichas), self.d.bpb), (368640, 32, (512, 2, 1, 2, 112, 2)))
        for n, _, cad, _ in self.d.fichas:
            self.assertEqual(cad, list(range(cad[0], cad[0] + len(cad))), n)

    def test_libres(self):
        """Fuera de los ficheros solo hay un cluster escrito: el de TEST, borrado, con el final del mapa 1 detras de sus dos bytes."""
        self.assertEqual([c for c, b in self.d.libres() if not D.vacio(b)], [262])
        self.assertEqual([x[1:3] for x in self.d.borrados], [(9, 262)])
        t = self.d.trozo(262)
        self.assertEqual(t[:7].hex(), "fe3edd3fdd3edd")
        self.assertEqual(t[9:280], D.lee("MAP1.DAT")[1033:])

    def test_put0(self):
        """PUT0.BIN es AUTOEXEC.BAS con nueve sectores de otra cosa en medio: trozos seguidos de MAP1.MAP, MAP1.DAT y MAP2.MAP, con sus fichas."""
        a, b = D.lee("PUT0.BIN"), D.lee("AUTOEXEC.BAS")
        self.assertEqual((a[:1024], a[5632:]), (b[:1024], b[5632:]))
        self.assertEqual(a[1024:2525], D.lee("MAP1.MAP")[3585:])
        self.assertEqual(a[2525:2537], b"\x02MAP1    DAT")
        self.assertEqual(a[2570:3874], D.lee("MAP1.DAT"))
        self.assertEqual(a[3874:3886], b"\x02MAP2    MAP")
        self.assertEqual(a[3919:5632], D.lee("MAP2.MAP")[:1713])

    def test_sin_pedir(self):
        """Los ficheros que no pide ningun programa."""
        t = " ".join(B.texto(b) for p in B.PROGRAMAS for _, _, b in P.lineas(p)).upper()
        no = [n for n, _, _, _ in self.d.fichas if '"%s"' % n not in t and not re.fullmatch(r"MAP\d\.(MAP|DAT)", n)]
        self.assertEqual(no, ["MAP 1.MAP", "PUT0.BIN", "SAMPLE", "TITLE.PIC"])
        self.assertEqual(D.lee("MAP 1.MAP"), D.lee("MAP1.MAP"))

    def test_title_pic(self):
        """BSAVE de una pantalla entera, cortado: dice 61441 bytes y trae 40205, 157 lineas de SCREEN 7."""
        b = D.lee("TITLE.PIC")
        self.assertEqual((b[:7].hex(), len(b) - 7, (len(b) - 7) // 256), ("fe000000f00000", 40205, 157))


class Mapas(unittest.TestCase):
    def test_los_ocho(self):
        n, v = T.maptitle()
        self.assertEqual((n, len(v)), (8, 10))
        for k in X.MAPAS:
            c = X.mapa(k)
            self.assertEqual((len(c), set(c)), (1296, {1, 2, 3, 4, 5}), k)
            _, x, y = v[k - 1]
            self.assertNotEqual(c[(y - 1) * 36 + x - 1], 3)

    def test_el_plano_sale_del_mapa(self):
        for k in X.MAPAS:
            self.assertEqual(X.dibujo("MAP%d.MAP" % k), X.plano(X.mapa(k), 8), k)

    def test_se_puede_llegar_a_todos_los_cuarteles(self):
        """Hay camino sin cruzar el rio desde el despliegue concentrado."""
        for k in X.MAPAS:
            c, (_, x, y) = X.mapa(k), T.maptitle()[1][k - 1]
            vistas, cola = {(31, 34)}, [(31, 34)]
            while cola:
                a, b = cola.pop()
                for i in range(-1, 2):
                    for j in range(-1, 2):
                        q = (a + i, b + j)
                        if q not in vistas and 1 <= q[0] <= 36 and 1 <= q[1] <= 36 and c[(q[1] - 1) * 36 + q[0] - 1] != 3:
                            vistas.add(q)
                            cola.append(q)
            self.assertIn((x, y), vistas, k)

    def test_el_vacio(self):
        self.assertEqual(set(X.mapa(0)), {1})


class Programas(unittest.TestCase):
    def test_ida_y_vuelta(self):
        for p in B.PROGRAMAS:
            for _, n, b in P.lineas(p):
                self.assertEqual(B.tokeniza(B.texto(b)), b, (p, n))

    def test_cuantas_lineas(self):
        self.assertEqual([len(P.lineas(p)) for p in B.PROGRAMAS], [240, 195, 623, 37, 19])

    def test_todo_explicado(self):
        self.assertEqual(P.comprueba(), 0)

    def test_lineas_sin_llegar(self):
        self.assertEqual({p: F.alcanza(p)[1] for p in B.PROGRAMAS}, {
            "AUTOEXEC.BAS": [], "INI": [60736, 60737, 60738, 60739, 60740, 60741, 60742, 60743, 60744, 60758, 61800],
            "MAIN": [8990, 18900, 54000, 54010, 54020, 54030, 59220], "END": [370, 61010], "SAMPLE": []})

    def test_solo_suena_beep(self):
        for p in B.PROGRAMAS:
            x = {t for _, _, b in P.lineas(p) for _, _, t in B.trozos(b)}
            self.assertFalse({"PLAY", "SOUND"} & x, p)

    def test_quien_firma(self):
        self.assertIn("Yasunori  Tanioka", linea("INI", 5))


class Fallos(unittest.TestCase):
    """Los fallos que se ven leyendo; tests/test_juego.py los ejecuta."""

    def test_mt(self):
        e, l = F.variables("MAIN")
        self.assertEqual((e["MT"], "MT" in l), ([25417], False))

    def test_bp_no_se_pone_a_cero_al_asaltar(self):
        for n in list(range(35000, 35201)) + list(range(30000, 30201)):
            t = next((B.texto(b) for _, k, b in P.lineas("MAIN") if k == n), "")
            self.assertNotIn("BP=0", t)
        self.assertIn("BP=0", linea("MAIN", 11100))

    def test_la_distancia_suma(self):
        self.assertIn("ABS(B(I,6)+B(J,6))", linea("MAIN", 1340))

    def test_municion_que_no_falla(self):
        """4015 solo deja pasar al que tiene cero, y 4020 salta si tiene menos de cuatro: 4030 no se ejecuta nunca."""
        self.assertTrue(linea("MAIN", 4015).endswith("A(I,1)<>0THEN4490"))
        self.assertEqual(linea("MAIN", 4020), "IFA(I,1)<4THEN4040")
        self.assertNotIn(4030, [q for _, _, b in P.lineas("MAIN") for _, q in F.destinos(b)])

    def test_and_por_or(self):
        self.assertTrue(linea("AUTOEXEC.BAS", 15505).startswith("IF X<1 AND Y<1 OR"))


class Textos(unittest.TestCase):
    def test_traducidos(self):
        self.assertEqual(T.comprueba(), 0)
        for j, (es, en) in T.traducciones().items():
            self.assertTrue(es and en, j)
            self.assertFalse(re.search("[ぁ-んァ-ヶ]", es + en), j)

    def test_nada_de_otros_juegos(self):
        """Ni un nombre del molde en las notas ni en las traducciones."""
        for f in ("tools/lineas.tsv", "tools/variables.tsv", "tools/traducciones.tsv", "src/put.notes"):
            with open(os.path.join(RAIZ, f), encoding="utf-8") as g:
                self.assertFalse(re.search(r"Marty|Lorraine|\bDoc\b|DeLorean|Data West|CPU\.OBJ", g.read()), f)


class Partidas(unittest.TestCase):
    def test_los_ocho_mapas(self):
        with open(os.path.join(RAIZ, "tools", "partidas.json"), encoding="utf-8") as f:
            p = json.load(f)
        self.assertEqual(sorted(p), sorted(["mapa_%d" % i for i in range(1, 9)] + ["genio", "sin_enemigos", "trampas", "pierde", "variada"]))
        for i in range(1, 9):
            t = [k.partition("+")[0] for k in p["mapa_%d" % i]["teclas"].split()][:7]
            self.assertEqual(t, ["1", str(i - 1), "y", "y", "h", "9", "3"])


if __name__ == "__main__":
    unittest.main()
