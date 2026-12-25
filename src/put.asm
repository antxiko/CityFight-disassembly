; ==========================================================================
; City Fight (Pony, 1986) para MSX2: el codigo maquina, PUT.BIN
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dd50


; ======================================================================
; CODIGO 0xdd50..0xdd53  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PUT.BIN: PINTAR LA VENTANA DE 9 x 9 CASILLAS =====
; Es todo el codigo maquina del juego: 287 bytes que INI carga en 0xDD50 (linea 9). Lo demas es BASIC.
;
; El mapa esta en la VRAM, desde 0xF000: 36 filas de 36 bytes, uno por casilla (1 llano, 2 bosque, 3 rio, 4 carretera, 5 edificio). En
; SCREEN 7 eso cae en las lineas 240 a 245 de la pagina 0, debajo de lo que se ve. Los cinco dibujos de FONT.DAT (16 x 12 puntos cada uno, en
; fila) estan arriba a la izquierda de la pagina 1. La rutina copia 81 dibujos, uno por casilla, con la orden LMMM del VDP.
;
; El BASIC deja en 0xDD6E y 0xDD6F la casilla de arriba a la izquierda (de 1 a 28) y llama con USR. Lo que le pasa entre parentesis (8 o 0)
; no se mira. Al acabar la partida, MAIN usa estas mismas direcciones (0xDD50 en adelante) para dejarle a END las bajas: INI vuelve a cargar
; el fichero cada vez.
; ----------------------------------------------------------------------
pinta_ventana:
	jp pinta		;dd50   ; Por encima de las variables

; ----------------------------------------------------------------------
; DATOS orden_vdp: Origen X (el terreno, por 16) y origen Y (0x0100: la pagina
;   1); destino X y destino Y; ancho 16 y alto 12; color y sentido (0); y la
;   orden, 0x90 (LMMM)
;   0xdd53..0xdd62  (15 bytes)

; ----------------------------------------------------------------------
; LAS QUINCE CASILLAS DE LA ORDEN DEL VDP: los registros 32 a 46, tal como se mandan
; ----------------------------------------------------------------------
DATA_orden_vdp:
	defw 00000h,00000h	; dd53
	defw 00000h,00000h	; dd57
	defw 00010h,0000ch	; dd5b
	defb 000h,000h,090h	; dd5f

; ----------------------------------------------------------------------
; DATOS sin_leer_1: Dos ceros que no lee nadie
;   0xdd62..0xdd64  (2 bytes)
DATA_sin_leer_1:
	defb 000h,000h	; dd62

; ----------------------------------------------------------------------
; DATOS base_mapa: Donde empieza el mapa en la VRAM: 0xF000
;   0xdd64..0xdd66  (2 bytes)
DATA_base_mapa:
	defw 0f000h	; dd64

; ----------------------------------------------------------------------
; DATOS dir_casilla: La casilla que se esta mirando, en la VRAM
;   0xdd66..0xdd68  (2 bytes)
DATA_dir_casilla:
	defw 00000h	; dd66

; ----------------------------------------------------------------------
; DATOS pila_guardada: La pila del BASIC, mientras dura la rutina
;   0xdd68..0xdd6a  (2 bytes)
DATA_pila_guardada:
	defw 00000h	; dd68

; ----------------------------------------------------------------------
; DATOS ventana_x: Donde se pinta la ventana: trae 10; INI pone 48 (linea 58)
;   0xdd6a..0xdd6c  (2 bytes)
DATA_ventana_x:
	defw 0000ah	; dd6a

; ----------------------------------------------------------------------
; DATOS ventana_y: Lo mismo hacia abajo: trae 10; INI pone 27 (linea 56)
;   0xdd6c..0xdd6e  (2 bytes)
DATA_ventana_y:
	defw 0000ah	; dd6c

; ----------------------------------------------------------------------
; DATOS casilla_x: La primera columna del mapa que se ve, desde 1 (la pone el
;   BASIC)
;   0xdd6e..0xdd6f  (1 bytes)
DATA_casilla_x:
	defb 001h	; dd6e

; ----------------------------------------------------------------------
; DATOS casilla_y: La primera fila, desde 1
;   0xdd6f..0xdd70  (1 bytes)
DATA_casilla_y:
	defb 001h	; dd6f

; ----------------------------------------------------------------------
; DATOS ancho_mapa: 36: las casillas de cada fila del mapa
;   0xdd70..0xdd71  (1 bytes)
DATA_ancho_mapa:
	defb 024h	; dd70

; ----------------------------------------------------------------------
; DATOS sin_leer_2: 36 (el alto del mapa, seguramente), 22 y 18: nadie los lee
;   0xdd71..0xdd74  (3 bytes)
DATA_sin_leer_2:
	defb 024h,016h,012h	; dd71

; ======================================================================
; CODIGO 0xdd74..0xde6e  (250 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; LA RUTINA: nueve filas de nueve casillas. B es la columna y C la fila, de 0 a 8
; ----------------------------------------------------------------------
pinta:
	di			;dd74   ; Sin interrupciones: la de la BIOS lee el registro de estado 0, y aqui se cambia al 2
	ld (0dd68h),sp		;dd75   ; La pila del BASIC, a un lado...
	ld sp,0dd4eh		;dd79   ; ...y otra propia, debajo del programa: baja hasta 0xDD40 y no llega a lo que AUTOEXEC deja en 0xDD2E
	xor a			;dd7c   ; Los tres a cero: columna 0, fila 0
	ld b,a			;dd7d
	ld c,a			;dd7e
	ld ix,00006h		;dd7f   ; En la 0x0006 de la BIOS esta el puerto para leer del VDP
	ld iy,00007h		;dd83   ; Y en la 0x0007, el de escribir
otra_casilla:
	push bc			;dd87
	call pinta_casilla		;dd88   ; Un dibujo, donde toque
	pop bc			;dd8b
	inc b			;dd8c   ; La casilla de la derecha
	ld a,009h		;dd8d   ; Tras la novena columna...
	cp b			;dd8f
	jr nz,otra_casilla		;dd90   ; ...se acaba la fila
	ld b,000h		;dd92   ; Fin de la fila: a la columna 0 de la de abajo
	inc c			;dd94   ; La fila siguiente
	ld a,009h		;dd95   ; Son nueve
	cp c			;dd97
	jr nz,otra_casilla		;dd98
	xor a			;dd9a
	ld b,00fh		;dd9b   ; El VDP, como lo espera la BIOS: mirando el estado 0
	call escribe_registro		;dd9d   ; Registro 15 = 0
	ld sp,(0dd68h)		;dda0   ; De vuelta a la pila del BASIC
	ei			;dda4
	ret			;dda5

; ----------------------------------------------------------------------
; UNA CASILLA: calcula donde va, mira que terreno es y manda la copia
; ----------------------------------------------------------------------
pinta_casilla:		; Entra con la columna en B y la fila en C (0 a 8)
	ld a,(0dd5bh)		;dda6   ; El ancho de un dibujo, 16...
	call multiplica		;dda9   ; ...por la columna
	ld de,(0dd6ah)		;ddac   ; Mas el borde izquierdo de la ventana
	add hl,de			;ddb0   ; HL: la columna en puntos
	ld (0dd57h),hl		;ddb1   ; Destino X
	push bc			;ddb4   ; B se necesita entera para multiplicar
	ld b,c			;ddb5   ; multiplica usa B: ahora, la fila
	ld a,(0dd5dh)		;ddb6   ; El alto, 12
	call multiplica		;ddb9   ; HL: 12 por la fila
	ld de,(0dd6ch)		;ddbc   ; Mas el borde de arriba
	add hl,de			;ddc0
	ld (0dd59h),hl		;ddc1   ; Destino Y
	pop bc			;ddc4
	ld a,(0dd6fh)		;ddc5   ; La fila del mapa: la primera que se ve, menos uno, mas la de la ventana
	dec a			;ddc8
	add a,c			;ddc9   ; A: la fila del mapa, desde 0
	push bc			;ddca
	ld b,a			;ddcb
	ld a,(0dd70h)		;ddcc   ; Por 36 casillas
	call multiplica		;ddcf   ; HL: donde empieza esa fila
	ld de,(0dd64h)		;ddd2   ; Mas 0xF000
	add hl,de			;ddd6
	ld a,(0dd6eh)		;ddd7   ; Y mas la columna
	dec a			;ddda
	pop bc			;dddb
	add a,b			;dddc   ; A: la columna del mapa, desde 0
	ld e,a			;dddd
	ld d,000h		;ddde
	add hl,de			;dde0   ; HL: la casilla, en la VRAM
	ld (0dd66h),hl		;dde1   ; La direccion queda apuntada, pero nadie la vuelve a leer
	call lee_vram		;dde4   ; El terreno, de 1 a 5
	and 007h		;dde7   ; Solo tres bits
	dec a			;dde9   ; Los dibujos se cuentan desde 0
	push bc			;ddea
	push af			;ddeb
	ld b,010h		;ddec   ; Cada uno, 16 puntos mas a la derecha
	pop af			;ddee
	call multiplica		;ddef   ; HL: por donde empieza el dibujo en la fila de FONT.DAT
	ld (0dd53h),hl		;ddf2   ; Origen X
	ld hl,00100h		;ddf5   ; Origen Y: la primera linea de la pagina 1
	ld (0dd55h),hl		;ddf8   ; Se vuelve a poner cada vez, aunque no cambia
	pop bc			;ddfb
	call manda_orden		;ddfc   ; Y se manda
	ret			;ddff

; ----------------------------------------------------------------------
; HL = A x B, a base de sumas y desplazamientos (el Z80 no sabe multiplicar)
; ----------------------------------------------------------------------
multiplica:
	push bc			;de00
	push de			;de01
	ld h,b			;de02   ; Los ocho bits de B salen por arriba, de uno en uno
	ld e,a			;de03
	ld d,000h		;de04   ; DE = A; HL empieza con B arriba y nada abajo
	ld l,d			;de06
	ld b,008h		;de07   ; Ocho vueltas
L_DE09:
	add hl,hl			;de09   ; Dobla lo que lleva y saca el bit siguiente
	jr nc,L_DE0D		;de0a
	add hl,de			;de0c   ; Si era un 1, suma A
L_DE0D:
	djnz L_DE09		;de0d
	pop de			;de0f
	pop bc			;de10
	ret			;de11

; ----------------------------------------------------------------------
; EL VDP
; ----------------------------------------------------------------------
lee_estado:		; A = el registro de estado A
	push bc			;de12
	ld b,08fh		;de13   ; 0x80 + 15: el registro que elige cual se lee
	ld c,(iy+000h)		;de15   ; El primer puerto de escribir, que da la BIOS
	inc c			;de18   ; El puerto de los registros es el siguiente al de los datos
	out (c),a		;de19   ; Primero el valor...
	out (c),b		;de1b   ; ...y luego el numero de registro
	ld c,(ix+000h)		;de1d   ; El puerto de leer
	inc c			;de20
	in a,(c)		;de21   ; Un byte: el estado pedido
	pop bc			;de23
	ret			;de24
escribe_registro:		; Registro B = A
	push bc			;de25
	ld c,(iy+000h)		;de26
	inc c			;de29
	out (c),a		;de2a   ; El valor
	ld a,b			;de2c
	or 080h		;de2d   ; El bit 7 dice que es un registro y no una direccion
	out (c),a		;de2f   ; El registro, con su bit 7
	pop bc			;de31
	ret			;de32
manda_orden:		; Espera a que el VDP acabe la copia anterior y le manda la siguiente
	ld a,002h		;de33   ; Estado 2, bit 0: ocupado
	call lee_estado		;de35
	and 001h		;de38   ; Mientras este a 1, a esperar
	jr nz,manda_orden		;de3a
	push bc			;de3c
	ld b,020h		;de3d   ; Del registro 32...
	ld c,00fh		;de3f   ; ...quince seguidos; con el ultimo, el 46, arranca
	ld hl,0dd53h		;de41   ; Por las quince casillas
otro_registro:
	ld a,(hl)			;de44
	call escribe_registro		;de45   ; Cada una, a su registro
	inc b			;de48
	inc hl			;de49
	dec c			;de4a
	jr nz,otro_registro		;de4b
	pop bc			;de4d
	ret			;de4e
lee_vram:		; A = el byte HL de la VRAM
	push bc			;de4f
	push hl			;de50
	ld a,h			;de51   ; Los dos bits altos de la direccion van al registro 14
	rlca			;de52   ; Los bits 15 y 14, a los dos de abajo
	rlca			;de53
	and 003h		;de54
	ld b,00eh		;de56
	call escribe_registro		;de58   ; Registro 14: el bloque de 16 KB
	ld c,(iy+000h)		;de5b
	inc c			;de5e   ; La parte baja...
	out (c),l		;de5f
	pop hl			;de61
	ld a,h			;de62
	and 03fh		;de63   ; ...y la alta sin esos dos bits: a 0 el 6, que es leer
	out (c),a		;de65
	ld c,(ix+000h)		;de67
	in a,(c)		;de6a   ; El byte
	pop bc			;de6c
	ret			;de6d

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas al final del fichero: nadie llega aqui
;   0xde6e..0xde6f  (1 bytes)
DATA_sobra:
	defb 0fdh	; de6e
