#!/usr/bin/env python3
"""Lo que se puede saber del BASIC sin ejecutarlo: a que lineas se llega, que variables se escriben y cuales se leen.

    flujo.py       lo imprime
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic as B  # noqa: E402

SALTAN = {"GOTO", "GOSUB", "THEN", "ELSE", "RESTORE", "RETURN", "RESUME"}


def piezas(b):
    """[(texto, es letra suelta)] sin lo que va entre comillas ni los comentarios."""
    r, cita = [], False
    for _, z, t in B.trozos(b):
        if z == b'"':
            cita = not cita
            r.append(('"', False))
        elif not cita:
            if t in ("REM", "'"):
                break
            r.append((t, len(z) == len(t) == 1 and t.isalnum() and z[0] == ord(t)))
    return r


def nombres(b):
    """[(posicion en piezas, nombre como lo ve el BASIC, si es matriz)]"""
    p, i, r = piezas(b), 0, []
    dato = False
    while i < len(p):
        t, suelta = p[i]
        dato = t == "DATA" or dato and t != ":"
        if suelta and t.isalpha() and not dato:
            j, n = i, ""
            while j < len(p) and p[j][1]:
                n += p[j][0]
                j += 1
            tipo = p[j][0] if j < len(p) and p[j][0] in ("$", "%") else ""
            k = j + len(tipo)
            anterior = next((x[0] for x in reversed(p[:i]) if x[0] != " "), "")
            defint = any(x[0] == "DEFINT" for x in p[:i]) and ":" not in [x[0] for x in p[[x[0] for x in p].index("DEFINT"):i]]
            orden = [x[0] for x in p[max([y for y, x in enumerate(p[:i]) if x[0] in (":", "THEN", "ELSE")] or [-1]) + 1:i] if x[0] != " "][:1]
            opcion = anterior == "," and (n in ("B", "BF") and orden == ["LINE"] or n == "S" and orden in (["BLOAD"], ["BSAVE"])) or n == "PAGE"
            if n != "AS" and not defint and not opcion:
                r.append((i, k, n[:2] + tipo, k < len(p) and p[k][0] == "(", anterior))
            i = k
        else:
            i += 1
    return r


def usos(b):
    """(escritas, leidas) de una linea."""
    p, esc, lee = piezas(b), set(), set()
    for i, k, n, m, ant in nombres(b):
        clave = n + ("()" if m else "")
        q = k
        if m:
            h = 0
            while True:
                h += {"(": 1, ")": -1}.get(p[q][0], 0)
                q += 1
                if not h:
                    break
        while q < len(p) and p[q][0] == " ":
            q += 1
        sig = p[q][0] if q < len(p) else ""
        en_input = [x[0] for x in p[:i]]
        ult = max([j for j, x in enumerate(en_input) if x == ":"] or [-1])
        orden = [x for x in en_input[ult + 1:] if x != " "]
        if ant in (":", "THEN", "ELSE", "", "FOR", "LET") and sig == "=":
            esc.add(clave)
        elif orden[:1] in (["INPUT"], ["READ"]):
            esc.add(clave)
        elif orden[:1] == ["DIM"]:
            pass
        else:
            lee.add(clave)
    return esc, lee


def destinos(b):
    """[(orden, linea)] a las que manda una linea."""
    p, r, modo = piezas(b), [], None
    for t, suelta in p:
        if t in SALTAN:
            modo = t
        elif t.isdigit() and not suelta and modo:
            r.append((modo, int(t)))
        elif t not in (" ", ","):
            modo = None
    return r


def sigue(b):
    """Si despues de esta linea se puede pasar a la siguiente."""
    p = [t for t, _ in piezas(b) if t != " "]
    if not p:
        return True
    if "IF" in p:
        if p.count("ELSE") < p.count("IF"):
            return True
        k = len(p) - 1 - p[::-1].index("ELSE")
        return not (salta(p[:k]) and salta(p[k:]))
    return not salta(p)


def salta(p):
    """Si la ultima orden de este trozo se va a otro sitio."""
    if len(p) > 1 and p[-2] in ("THEN", "ELSE") and p[-1].isdigit():
        return True
    ult = p[max([i for i, t in enumerate(p) if t in (":", "THEN", "ELSE")] or [-1]) + 1:]
    return (ult[:1] in (["GOTO"], ["RETURN"], ["RUN"], ["END"], ["RESUME"]) or ult == ["STOP"] or any(t == "RUN" for t in p))


def alcanza(k):
    """(lineas a las que se llega, a las que no)"""
    ls = B.lineas(B.leido(k))[0]
    n = [x[1] for x in ls]
    sig = dict(zip(n, n[1:]))
    d = {x[1]: x[2] for x in ls}
    vistas, cola = set(), [n[0]]
    while cola:
        x = cola.pop()
        if x in vistas or x is None:
            continue
        vistas.add(x)
        cola += [q for _, q in destinos(d[x]) if q]                      # ON ERROR GOTO 0 no es una linea
        if sigue(d[x]):
            cola.append(sig.get(x))
    return sorted(vistas), [x for x in n if x not in vistas]


def variables(k):
    e, l = {}, {}
    for _, n, b in B.lineas(B.leido(k))[0]:
        a, c = usos(b)
        for v in a:
            e.setdefault(v, []).append(n)
        for v in c:
            l.setdefault(v, []).append(n)
    return e, l


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    for k in B.PROGRAMAS:
        si, no = alcanza(k)
        e, l = variables(k)
        print("%s: %d lineas; no se llega a %d: %s" % (k, len(si) + len(no), len(no), no))
        print("   variables:", " ".join(sorted(set(e) | set(l))))
        print("   se escriben y no se leen:", {v: e[v] for v in sorted(set(e) - set(l))})
        print("   se leen y no se escriben:", {v: l[v] for v in sorted(set(l) - set(e))})
