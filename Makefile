# City Fight (Pony, 1986) para MSX2 - desensamblado
#
# Un disco de una cara: cinco programas en BASIC (AUTOEXEC.BAS, INI, MAIN, END y SAMPLE), 287 bytes de codigo maquina (PUT.BIN), dos
# pantallas de titulo, ocho mapas y una partida empezada (DATA).
#
# El orden: sacar los ficheros del disco -> trazar el codigo maquina y generar los seis listados -> ensamblarlos, volver a montar el disco y
# comprobar que sale byte a byte -> las comprobaciones que el reensamblado NO cubre.
# El disco no se distribuye: hace falta en la raiz como cityfight.dsk, y `make comprueba` verifica su sha256.

JUEGO  = put
SHA    = 227bfd636c8abb055bb7470e5c8b1fa8a33d82e7e5767d0d2d007172ec40150a
SRC    = src
WORK   = work
W      = $(WORK)
ORG    = 0xDD50
TAM    = 0x11F
PARTES = $(W)/partes
MONTA  = $(W)/monta
TITULO = City Fight (Pony, 1986) para MSX2: el codigo maquina, PUT.BIN
BASICO = autoexec ini main end sample
export JUEGO TAM W ORG

all: listado verify sanity

cityfight.dsk:
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es el disco de City Fight (Pony, 1986) para MSX2, de 368640 bytes."
	@echo "     sha256: $(SHA)"
	@echo "=================================================================="
	@false

comprueba: cityfight.dsk
	@echo "$(SHA)  cityfight.dsk" | shasum -a 256 -c -

$(PARTES)/$(JUEGO).bin: cityfight.dsk tools/monta.py tools/disco.py
	@python3 tools/monta.py extrae

$(W)/$(JUEGO).trace.json: $(PARTES)/$(JUEGO).bin $(SRC)/$(JUEGO).entries $(SRC)/$(JUEGO).nocode
	python3 tools/z80trace.py $(PARTES)/$(JUEGO).bin $(ORG) $(SRC)/$(JUEGO).entries $(W)/$(JUEGO) $(SRC)/$(JUEGO).nocode

trace: $(W)/$(JUEGO).trace.json

listado: comprueba $(W)/$(JUEGO).trace.json $(SRC)/$(JUEGO).notes
	python3 tools/mkasm.py $(PARTES)/$(JUEGO).bin $(ORG) $(W)/$(JUEGO).trace.json \
	        $(SRC)/$(JUEGO).notes $(WORK)/msx.sym $(SRC)/$(JUEGO).asm "$(TITULO)"
	python3 tools/programa.py genera

# La prueba que decide si el desensamblado es fiable: los seis listados dan sus bytes, y con ellos sale el disco entero.
verify: comprueba $(PARTES)/$(JUEGO).bin
	@mkdir -p $(MONTA)
	@sh tools/verify_build.sh $(SRC)/$(JUEGO).asm $(PARTES)/$(JUEGO).bin $(ORG) sin $(MONTA)
	@set -e; for n in $(BASICO); do sh tools/verify_build.sh $(SRC)/$$n.asm $(PARTES)/$$n.bin 0x8000 sin $(MONTA); done
	@echo "== el disco, montado con lo reensamblado =="
	@python3 tools/monta.py monta $(MONTA)

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o lineas sin explicar.
sanity: $(W)/$(JUEGO).trace.json
	@echo "=================================================================="
	@echo " ningun byte declarado como datos puede salir como codigo, ni una entrada caer en datos"
	@echo "=================================================================="
	@python3 tools/check_trace.py $(W)/$(JUEGO).trace.json $(SRC)/$(JUEGO).nocode
	@python3 tools/check_datos_como_codigo.py $(W) $(SRC)
	@python3 tools/check_entradas.py $(SRC)/$(JUEGO).entries $(SRC)/$(JUEGO).notes $(SRC)/$(JUEGO).nocode
	@python3 tools/check_notas.py $(SRC)/$(JUEGO).notes $(SRC)/$(JUEGO).asm
	@echo "=================================================================="
	@echo " ni un byte del codigo maquina sin asignar"
	@echo "=================================================================="
	@python3 tools/presupuesto.py $(W) $(SRC)
	@python3 tools/densidad.py $(SRC)/$(JUEGO).asm
	@echo "=================================================================="
	@echo " ni una linea de los cinco programas en BASIC sin explicar, ni un byte del disco"
	@echo "=================================================================="
	@python3 tools/programa.py comprueba
	@echo "=================================================================="
	@echo " todos los textos en japones, traducidos"
	@echo "=================================================================="
	@python3 tools/textos.py comprueba

test:
	@python3 -m unittest tests.test_listado -v
	@$(PYIMG) -m unittest tests.test_juego -v

.PHONY: all comprueba trace listado verify sanity test

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar el disco. Necesitan PIL, numpy y lameenc (el python de Programs), gcc y las ROM de un MSX2 japones.
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
SALIDA ?= $(W)/web

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)

.PHONY: imagenes gif sonidos

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
