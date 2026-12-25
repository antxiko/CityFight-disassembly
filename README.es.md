# City Fight - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **City Fight** (Pony / TSR, 1986) para MSX, un disquete con 1.114 líneas de BASIC y 287 bytes de código máquina.

- **100 %** del binario explicado: 253 bytes de código y 34 de datos con nombre; ni un byte sin asignar.
- **52,1 %** de las instrucciones comentadas, 12 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los ocho mapas, enteros: [LOS MAPAS](docs/es/LOS-MAPAS.md). Las reglas con sus números, tiro a tiro: [LAS REGLAS](docs/es/LAS-REGLAS.md).
- El fuego que cae siempre donde no es, y otros trece hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md). Las 1.114 líneas, explicadas: [EL PROGRAMA](docs/es/EL-PROGRAMA.md).
- Cada imagen y cada sonido sale de leer el disquete o de ejecutarlo en un MSX2 emulado por nosotros.

La web: <https://antxiko.github.io/CityFight-disassembly/es/>
(en inglés: <https://antxiko.github.io/CityFight-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `cityfight.dsk` (sha1 `eeffcfce...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
