#!/usr/bin/env python3
"""Saca del disco el codigo maquina y los cinco programas en BASIC, y vuelve a montar el disco con lo reensamblado.

    monta.py extrae          work/partes/put.bin (sin su cabecera) y los cinco programas; de paso, todos los ficheros a work/disco
    monta.py monta CARPETA   mete en el disco los .bin de esa carpeta y comprueba que sale byte a byte
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402

PARTES = [("put", "PUT.BIN", 7), ("autoexec", "AUTOEXEC.BAS", 0), ("ini", "INI", 0), ("main", "MAIN", 0), ("end", "END", 0), ("sample", "SAMPLE", 0)]


def extrae():
    d = D.abre()
    for c in ("partes", "disco"):
        os.makedirs(os.path.join(RAIZ, "work", c), exist_ok=True)
    for n, f, q in PARTES:
        with open(os.path.join(RAIZ, "work", "partes", n + ".bin"), "wb") as g:
            g.write(d.lee(f)[q:])
    for n, _, _, _ in d.fichas:
        with open(os.path.join(RAIZ, "work", "disco", n), "wb") as g:
            g.write(d.lee(n))


def monta(c):
    d = D.abre()
    o = bytearray(d.b)
    for n, f, salta in PARTES:
        _, largo, cad, _ = next(x for x in d.fichas if x[0] == f)
        with open(os.path.join(c, n + ".bin"), "rb") as g:
            b = g.read()
        assert len(b) == largo - salta, (n, len(b), largo)
        p = D.DATOS + (cad[0] - 2) * D.TROZO + salta                   # los ficheros van seguidos: lo comprueba tests/test_listado.py
        o[p:p + len(b)] = bytes(len(b))
        o[p:p + len(b)] = b
    igual = bytes(o) == d.b
    print("  cityfight.dsk: %d bytes, %s" % (len(o), "igual que el original" if igual else "DISTINTO"))
    return 0 if igual else 1


if __name__ == "__main__":
    sys.exit(monta(sys.argv[2]) if sys.argv[1] == "monta" else extrae())
