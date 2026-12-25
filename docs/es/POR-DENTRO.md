# Por dentro

## Rehacer el disquete

El disquete no se distribuye. Con el tuyo en la raíz como `cityfight.dsk` (368.640 bytes, sha1 `eeffcfcec852eb9b3de4fba9d921a8d17bb731ae`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el disquete montado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y las ROM de un MSX2 japonés)
    make web          # las páginas, con Jekyll

## Las cifras del código máquina

| | |
|---|---|
| bytes | 287 |
| de ellos, código | 253 |
| y datos, con nombre | 34 |
| bytes sin identificar | 0 |
| instrucciones | 140 |
| instrucciones comentadas | 73 (52,1 %) |
| rutinas y etiquetas | 12 |

Solo hace una cosa: pintar la ventana del mapa (`pinta_ventana`, 0xDD50), con 81 copias, una por casilla. Todo lo demás es BASIC.

## Las comprobaciones

- **10.890 pantallas** de 13 partidas, pintadas desde el disquete y comparadas con el juego ejecutado: 0 puntos distintos.
- Las 10.272 casillas de los ocho mapas, tal como salen en la ventana: 0 distintas.
- En las partidas se ejecutan 1.041 de las 1.114 líneas.

Los tiempos de carga son aproximados: la disquetera no está emulada al detalle.

## Los ficheros

| Fichero | Qué es |
|---|---|
| AUTOEXEC.BAS, INI, MAIN, END | el juego |
| PUT.BIN | el código máquina |
| TITLE-1, TITLE-2 | las dos pantallas de la portada |
| LOGO.DAT | el rótulo |
| FONT.DAT | los cinco terrenos |
| MAP1.DAT a MAP8.DAT | los mapas: 36 filas de 36 números, del 1 al 5 |
| MAP1.MAP a MAP8.MAP | sus planos pequeños, ya dibujados |
| MAPTITLE | los nombres y dónde está cada cuartel |
| DATA | lo que un programa le pasa a otro. **No es una partida grabada** |
| SAMPLE, TITLE.PIC, PUT0.BIN, MAP 1.MAP | restos |

Hay cuatro volcados del disquete. El juego es igual en todos.
