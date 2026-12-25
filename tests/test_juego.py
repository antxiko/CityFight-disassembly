"""El juego de verdad, ejecutado con sus teclas en el MSX2 emulado: hacen falta las tres ROM (tools/maquina.py). Tarda unos minutos.

Las trece partidas de tools/partidas.json, enteras, las compara `python tools/coteja.py`; aqui van una muestra, los mapas y los fallos."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import escenas  # noqa: E402
import formatos as X  # noqa: E402
import maquina as M  # noqa: E402
import observa  # noqa: E402
import partida as P  # noqa: E402
import pruebas as Q  # noqa: E402
import recorrido  # noqa: E402
import sonidos  # noqa: E402

PARTIDAS = P.partidas()


class Cotejos(unittest.TestCase):
    def test_ventanas_de_los_ocho_mapas(self):
        """Con los cursores, los 36 x 36 de cada mapa en la ventana, comparados con mapa_grande() salvo donde hay letras encima."""
        n = 0
        for k in X.MAPAS:
            p = P.Partida()
            p.juega("1 %d y n l 1 1 ^ ^ ^ < < <" % (k - 1))
            an, _, g = X.mapa_grande(X.mapa(k))
            for fy in range(4):
                for fx in range(4):
                    m = p.m
                    kx, ky = m.lee(0xDD6E), m.lee(0xDD6F)
                    self.assertEqual((kx, ky), (fx * 9 + 1, fy * 9 + 1))
                    pelotones = {(a[5], a[6]) for a in m.matriz("A")}
                    for j in range(9):
                        for i in range(9):
                            if (kx + i, ky + j) in pelotones:
                                continue
                            v = m.puntos(48 + 16 * i, 27 + 12 * j, 16, 12)
                            q = b"".join(g[((ky - 1 + j) * 12 + f) * an + (kx - 1 + i) * 16:((ky - 1 + j) * 12 + f) * an + (kx + i) * 16] for f in range(12))
                            self.assertEqual(v, q, (k, kx + i, ky + j))
                            n += 1
                    if fx < 3:
                        p.pulsa(">")
                if fy < 3:
                    p.juega("< < < v")
        print("\n    casillas comparadas:", n)
        self.assertEqual(n, 8 * (1296 - 12))

    def test_partidas(self):
        for n, final in (("mapa_7", 80), ("pierde", -1120)):
            g = coteja.coteja(PARTIDAS[n]["teclas"])
            self.assertEqual((g.mal, g.pregunta[0], g.m.valor("SC")), ([], "END", final), n)
            self.assertGreater(g.n, 300)

    def test_finales(self):
        r = escenas.finales()
        self.assertEqual(len({im.tobytes() for im in r.values()}), 10)

    def test_sample(self):
        self.assertEqual(recorrido.sample()[:2], ("SAMPLE", 0))

    def test_editor(self):
        self.assertEqual(recorrido.editor()[0], (2, 2, 9))

    def test_suena(self):
        s = sonidos.graba("ataque_enemigo")
        self.assertEqual(sum(1 for _, r, v in s if r == 8 and v), 20)


class Fallos(unittest.TestCase):
    def test_fuego_conjunto(self):
        """El blanco, en 31,31, queda entero; el que estaba en la casilla 11,11 (el numero del recuadro) cae."""
        a, b, t = Q.fuego_conjunto()
        self.assertEqual((a, b), (5, 0))
        self.assertIn("X=31 Y=31", t[0])
        self.assertIn("X=11 Y=11 ヘノ コウゲギ", t[-1])

    def test_fuego_conjunto_sin_tocar_nada(self):
        r = observa.observa(PARTIDAS["variada"]["teclas"])["conjuntos"]
        self.assertEqual((len(r), sum(x["bajas"] for x in r)), (4, 0))
        self.assertTrue(all(x["blanco"] != x["tira_a"] for x in r))

    def test_arrastre(self):
        self.assertEqual(Q.arrastre(), list(range(15, 181, 15)))
        self.assertEqual([x[1] for x in Q.misma_casilla()], [40, 55])

    def test_se_borra_solo(self):
        self.assertEqual(Q.se_borra_solo(), [(6, 5, 0), (7, 5, 5)])

    def test_municion(self):
        r = Q.municion_negativa()
        self.assertEqual((r[:2], set(r[2:])), ([0, -1], {(-1, 10)}))
        self.assertEqual(Q.aviso_que_no_sale(), {4020: 66, 4030: 0, 4040: 66, 4300: 0})

    def test_cuelgue(self):
        self.assertEqual(Q.cuelgue()[1], {30860})

    def test_linea_de_tiro(self):
        r = {k: v[1] for k, v in Q.linea_de_tiro().items()}
        self.assertEqual(r, {"a la derecha, con edificios por medio": True, "a la izquierda, con edificios por medio": False,
                             "a la derecha, sin nada por medio": False, "a la izquierda, sin nada por medio": True})

    def test_mando(self):
        r = Q.mando(60)
        self.assertEqual((r["cerca"], r["lejos pero en la misma columna"]), (0, 0))
        self.assertGreater(r["lejos"], .75)
        self.assertTrue(.05 < r["muerto"] < .45)

    def test_cuartel(self):
        r = Q.cuartel()
        self.assertEqual((r[1], r[2] > 0, r[3], r[4], r[5]), (1, True, 0, ("MAIN", 10100), "END"))

    def test_mina(self):
        self.assertTrue(all(x[0] for x in Q.minas()[1]))

    def test_baja_de_regalo(self):
        n, _, v = Q.baja_de_regalo()
        self.assertGreater(n, 5)
        self.assertIn((0, 1), v)

    def test_retirada(self):
        self.assertEqual(Q.retirada()[1], -1000)

    def test_editor(self):
        self.assertEqual([x[1] for x in Q.cuartel_fuera()], [False, False, True])

    def test_disco_nuevo(self):
        t, s, f = Q.otro_disco()
        self.assertIn("File not found in 12500", s)
        self.assertEqual(f, ["MAPTITLE"])

    def test_protegido(self):
        self.assertIn("カキコミ デキマセン", Q.protegido()[0])


if __name__ == "__main__":
    unittest.main()
