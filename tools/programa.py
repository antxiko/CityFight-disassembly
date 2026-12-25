#!/usr/bin/env python3
"""Los cinco programas en BASIC: AUTOEXEC.BAS, INI, MAIN, END y SAMPLE. Lo que hace cada trozo, en castellano y en ingles, sale de
tools/lineas.tsv (programa, primera linea, ultima, castellano, ingles), y los textos traducidos, de tools/traducciones.tsv.

    programa.py genera       escribe src/*.bas (el texto) y src/*.asm (cada linea con sus bytes, lo que hace y lo que dice)
    programa.py comprueba    que el texto vuelve a dar los bytes del disco, que no hay linea ni variable sin explicar, que cada salto cae en
                             una linea que existe, y en que se va cada byte del disco
"""
import os
import sys
import unicodedata

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import flujo as F  # noqa: E402
import textos as T  # noqa: E402

FICHERO = {"AUTOEXEC.BAS": "autoexec", "INI": "ini", "MAIN": "main", "END": "end", "SAMPLE": "sample"}
QUE = {"AUTOEXEC.BAS": "el titulo, la eleccion del mapa y el editor", "INI": "las preguntas y el despliegue", "MAIN": "la partida",
       "END": "el resultado", "SAMPLE": "una prueba que no llama nadie"}

with open(os.path.join(AQUI, "lineas.tsv"), encoding="utf-8") as _f:
    NOTAS = [(p, int(a), int(b), es, en) for p, a, b, es, en in (x.split("\t") for x in _f.read().split("\n") if x)]

# programa (o * para INI y MAIN, que las comparten), variable, castellano, ingles
with open(os.path.join(AQUI, "variables.tsv"), encoding="utf-8") as _f:
    VARIABLES = {tuple(x.split("\t")[:2]): x.split("\t")[2:] for x in _f.read().split("\n") if x}


def variable(p, v):
    return VARIABLES.get((p, v)) or (VARIABLES.get(("*", v)) if p in ("INI", "MAIN") else None)


def lineas(p):
    """[(direccion, numero, bytes)]"""
    return B.lineas(B.leido(p))[0]


def explica(p, n, i=0):
    """Lo que hace el trozo donde esta la linea n (i = 0 en castellano, 1 en ingles): la nota mas estrecha que la cubre."""
    c = [(b - a, a, b, t) for q, a, b, *t in NOTAS if q == p and a <= n <= b]
    return min(c)[3][i] if c else ""


def usadas(p):
    e, l = F.variables(p)
    return sorted(set(e) | set(l))


def llano(s):
    s = s.replace("ñ", "ni").replace("«", '"').replace("»", '"').replace("¡", "").replace("¿", "").replace("º", "")
    return "".join(c for c in unicodedata.normalize("NFD", s) if not unicodedata.combining(c))


def genera():
    tr = T.traducciones()
    for p, f in FICHERO.items():
        ls = lineas(p)
        with open(os.path.join(RAIZ, "src", f + ".bas"), "w", encoding="utf-8", newline="\n") as g:
            g.write("".join("%d %s\n" % (n, B.texto(b)) for _, n, b in ls))
        no = F.alcanza(p)[1]
        o = ["; City Fight (Pony, 1986) para MSX2: %s, %d lineas" % (QUE[p], len(ls)),
             "; Es el fichero %s. El mismo programa, solo en texto: src/%s.bas. Generado por tools/programa.py" % (p, f), ";",
             "; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.", ";",
             "; LAS VARIABLES (el BASIC solo mira las dos primeras letras)"]
        o += [";   %-5s %s" % (v, llano(variable(p, v)[0])) for v in usadas(p)]
        o += ["", "\torg 0%04xh" % (B.INICIO - 1), "\tdefb 0ffh\t\t;8000   la marca de programa guardado; en la memoria no se queda", ""]
        dicho = None
        ts = {}
        for q, n, t in T.textos():
            if q == p:
                ts.setdefault(n, []).append(t)
        for a, n, b in ls:
            e = explica(p, n)
            if e != dicho:
                o += ["", "; %s" % llano(e)]
                dicho = e
            o.append("l%d:\tdefw l%d_fin,%d\t\t;%04x   %d%s" % (n, n, n, a, n, "   (no se llega nunca)" if n in no else ""))
            for i, z, t in B.ordenes(b):
                for j in range(i, z, 24):
                    o.append("\tdefb %s\t;%04x%s" % (",".join("0%02xh" % x for x in b[j:min(z, j + 24)]), a + 4 + j, "   " + t if j == i else ""))
            o += ["\tdefb 000h", "l%d_fin:" % n]
            o += [";     %s" % llano(tr[t][0]) for t in ts.get(n, []) if tr[t][0] != t]
        fin = ls[-1][0] + 5 + len(ls[-1][2])
        o += ["", "; No hay mas lineas", "\tdefw 00000h\t\t;%04x" % fin]
        cola = B.leido(p)[fin + 2 - B.INICIO:]
        if cola:
            o.append("\tdefb %s\t;%04x   lo que sobra en el fichero" % (",".join("0%02xh" % x for x in cola), fin + 2))
        o.append("")
        with open(os.path.join(RAIZ, "src", f + ".asm"), "w", encoding="utf-8", newline="\n") as g:
            g.write("\n".join(o))
        print("  src/%s.bas: %d lineas; src/%s.asm: %d renglones; cola de %d bytes" % (f, len(ls), f, len(o), len(cola)))


def comprueba():
    mal, vs, total = [], set(), [0, 0]
    for p, f in FICHERO.items():
        ls = lineas(p)
        ns = {n for _, n, _ in ls}
        with open(os.path.join(RAIZ, "src", f + ".bas"), encoding="utf-8") as g:
            if not B.leido(p).startswith(B.programa(g.read())):
                mal.append("%s.bas no da los bytes del disco" % f)
        mal += ["%s %d sin explicar" % (p, n) for n in sorted(ns) for i in (0, 1) if not explica(p, n, i)]
        s = [(n, d) for _, n, b in ls for _, d in F.destinos(b) if d]
        mal += ["%s %d salta a la %d, que no existe" % (p, n, d) for n, d in s if d not in ns]
        for v in usadas(p):
            if variable(p, v):
                vs.add((p, v) if (p, v) in VARIABLES else ("*", v))
            else:
                mal.append("variable %s de %s sin explicar" % (v, p))
        k = sum(len(B.ordenes(b)) for _, _, b in ls)
        total = [total[0] + len(ls), total[1] + k]
        print("  %-12s %3d lineas, todas explicadas; %d saltos, %d ordenes; no se llega a %d" % (p, len(ls), len(s), k, len(F.alcanza(p)[1])))
    print("  en total: %d lineas, %d ordenes, %d trozos explicados, %d variables" % (total[0], total[1], len(NOTAS), len(vs)))
    for q, a, b, _, _ in NOTAS:
        ns = {n for _, n, _ in lineas(q)}
        if a not in ns or b not in ns:
            mal.append("nota de lineas que no existen: %s %d-%d" % (q, a, b))
    mal += ["variable %s que no se usa" % (v,) for v in sorted(set(VARIABLES) - vs)]
    d = D.abre()
    s = {"arranque": 512, "las dos FAT": 2048, "directorio": 3584}
    colas = 0
    for n, largo, cad, _ in d.fichas:
        q = n
        if n[:3] == "MAP" and n[3:4].isdigit():
            q = "ocho mapas: planos (.MAP)" if n.endswith(".MAP") else "ocho mapas: numeros (.DAT)"
        s[q] = s.get(q, 0) + largo
        colas += len(cad) * D.TROZO - largo
    s["finales de cluster, detras de los ficheros"] = colas
    libres = d.libres()
    s["clusters libres, a 0xE5"] = sum(len(b) for _, b in libres if D.vacio(b))
    s["el del fichero borrado TEST"] = sum(len(b) for _, b in libres if not D.vacio(b))
    for q, v in s.items():
        print("    %-46s %6d" % (q, v))
    print("    %-46s %6d de %d" % ("total", sum(s.values()), len(d.b)))
    if sum(s.values()) != len(d.b) or any(set(b) != {0xE5} for _, b in libres if D.vacio(b)):
        mal.append("no cuadra el disco")
    for m in mal:
        print("  MAL: " + m)
    print("  OK: ni una linea ni un byte del disco sin explicar" if not mal else "  %d fallos" % len(mal))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(comprueba() if sys.argv[1:] == ["comprueba"] else genera())
