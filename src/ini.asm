; City Fight (Pony, 1986) para MSX2: las preguntas y el despliegue, 195 lineas
; Es el fichero INI. El mismo programa, solo en texto: src/ini.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A$()  los nombres de los pelotones propios
;   A()   los doce pelotones propios, con diez datos cada uno
;   B$()  los nombres de los pelotones enemigos
;   B()   los pelotones enemigos, con diez datos cada uno
;   BC()  de terreno a numero de color
;   C$    el nombre del fichero del mapa
;   C$()  los nombres de las ordenes
;   CC()  de numero de color a color
;   D()   1 si el peloton propio entra en el ataque
;   DU    para gastar numeros al azar, para lo que devuelve USR y, en MAIN, que renglon de la lista se pinta
;   E()   1 si el peloton enemigo cuenta en lo que se esta haciendo
;   EF    1 para pintar los puntos blancos y nada mas; en MAIN nadie lo pone
;   F()   las trece minas: columna y fila
;   FF    1 con trampas, 0 en combate real
;   FL    el nivel del enemigo, de 1 a 9
;   FM    el numero del ultimo peloton enemigo
;   G$    la letra del peloton que se pinta
;   GG    un peloton o el terreno de una casilla
;   HX    la ventana: su columna en recuadros, de 1 a 10
;   HY    la ventana: su fila en recuadros
;   I     cuentas; casi siempre, el peloton
;   I$    la tecla
;   IX    donde estaba la ventana: columna
;   IY    donde estaba la ventana: fila
;   J     cuentas; y si se ha encontrado algo
;   J$    la tecla, en la ayuda
;   J1    cuentas; en las ordenes del enemigo, a cuantos ve
;   K     cuentas; en las ordenes del enemigo, el companiero mas cercano
;   KX    la primera columna que se ve en la ventana
;   KY    la primera fila que se ve en la ventana
;   LC    el numero de color del punto que se pinta
;   LD    la linea de tiro: 0 no cuenta, 1 a medias, 2 del todo
;   LO    cuentas, en la ayuda
;   LX    el punto del plano: X
;   LY    el punto del plano: Y
;   M     el numero del mapa
;   MF    como ha acabado: 1 cuartel tomado, 2 el comandante se ha ido, 0 lo demas
;   MP    tus puntos de este turno
;   MX    el cuartel enemigo: columna
;   MY    el cuartel enemigo: fila
;   OC    el terreno que hay bajo el punto que parpadea
;   OI    cuentas, en la ayuda
;   OO    el peloton que parpadea en la ayuda
;   OX    el punto que parpadea: X
;   OY    el punto que parpadea: Y
;   TU    el turno
;   X     una columna al azar
;   Y     una fila al azar
;   ZZ    lo probable que es que te vean al atacar en grupo: 0,6 u 0,85

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El letrero del autor: "City Fight Main Program - 1 for MSX-2 ver.6/11, Computer Game System & Program by Yasunori Tanioka"
l1:	defw l1_fin,1		;8001   1
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;8005   '************************************************************************
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;801d
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;8035
	defb 02ah,02ah,02ah	;804d
	defb 000h
l1_fin:
l2:	defw l2_fin,2		;8051   2
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,043h,069h,074h,079h,020h,046h,069h,067h,068h,074h,020h,020h,020h,020h	;8055   '*      City Fight       Main Program - 1  for M S X - 2     ver.6/11   *
	defb 020h,020h,020h,04dh,061h,069h,06eh,020h,050h,072h,06fh,067h,072h,061h,06dh,020h,02dh,020h,031h,020h,020h,066h,06fh,072h	;806d
	defb 020h,04dh,020h,053h,020h,058h,020h,02dh,020h,032h,020h,020h,020h,020h,020h,076h,065h,072h,02eh,036h,02fh,031h,031h,020h	;8085
	defb 020h,020h,02ah	;809d
	defb 000h
l2_fin:
l3:	defw l3_fin,3		;80a1   3
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;80a5   '*                                                                      *
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;80bd
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;80d5
	defb 020h,020h,02ah	;80ed
	defb 000h
l3_fin:
l4:	defw l4_fin,4		;80f1   4
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,043h,06fh,06dh,070h	;80f5   '*                Computer Game System  &  Program                      *
	defb 075h,074h,065h,072h,020h,047h,061h,06dh,065h,020h,053h,079h,073h,074h,065h,06dh,020h,020h,026h,020h,020h,050h,072h,06fh	;810d
	defb 067h,072h,061h,06dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8125
	defb 020h,020h,02ah	;813d
	defb 000h
l4_fin:
l5:	defw l5_fin,5		;8141   5
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8145   '*                            by  Yasunori  Tanioka                     *
	defb 020h,020h,020h,020h,020h,020h,020h,020h,062h,079h,020h,020h,059h,061h,073h,075h,06eh,06fh,072h,069h,020h,020h,054h,061h	;815d
	defb 06eh,069h,06fh,06bh,061h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8175
	defb 020h,020h,02ah	;818d
	defb 000h
l5_fin:
l6:	defw l6_fin,6		;8191   6
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;8195   '************************************************************************
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;81ad
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;81c5
	defb 02ah,02ah,02ah	;81dd
	defb 000h
l6_fin:

; Cualquier error devuelve al titulo; CTRL+STOP no hace nada
l7:	defw l7_fin,7		;81e1   7
	defb 092h,020h,01ch,058h,002h,02ch,00ch,02dh,0ddh,03ah	;81e5   CLEAR 600,&HDD2D:
	defb 095h,020h,090h,020h,08dh,020h,00eh,030h,0f2h,03ah	;81ef   ON STOP GOSUB 62000:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,094h,0f2h,03ah	;81f9   ON ERROR GOTO 62100:
	defb 090h,020h,095h	;8203   STOP ON
	defb 000h
l7_fin:

; El numero del mapa que ha dejado AUTOEXEC
l8:	defw l8_fin,8		;8207   8
	defb 04dh,0efh,0ffh,097h,028h,00ch,030h,0ddh,029h,03ah	;820b   M=PEEK(&HDD30):
	defb 049h,024h,0efh,0ffh,082h,028h,0ffh,093h,028h,04dh,029h,02ch,0ffh,092h,028h,0ffh,093h,028h,04dh,029h,029h,0f2h,012h,029h	;8215   I$=RIGHT$(STR$(M),LEN(STR$(M))-1)
	defb 000h
l8_fin:

; Carga el codigo maquina
l9:	defw l9_fin,9		;822e   9
	defb 0cfh,020h,022h,070h,075h,074h,02eh,042h,049h,04eh,022h	;8232   BLOAD "put.BIN"
	defb 000h
l9_fin:

; La pantalla: el rotulo, el plano del mapa y, en la pagina 1, los cinco dibujos de terreno
l10:	defw l10_fin,10		;823e   10
	defb 0c5h,020h,018h,03ah	;8242   SCREEN 7:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,094h,0f2h	;8246   ON ERROR GOTO 62100
	defb 000h
l10_fin:
l11:	defw l11_fin,11		;8250   11
	defb 0bdh,020h,00fh,00fh,02ch,012h,03ah	;8254   COLOR 15,1:
	defb 0afh,020h,028h,011h,02ch,011h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,015h,02ch,042h,046h	;825b   LINE (0,0)-(511,211),4,BF
	defb 000h
l11_fin:
l12:	defw l12_fin,12		;8271   12
	defb 0d6h,020h,022h,06ch,06fh,067h,06fh,02eh,064h,061h,074h,022h,020h,0d9h,020h,028h,00fh,010h,02ch,013h,029h,02ch,011h,02ch	;8275   COPY "logo.dat" TO (16,2),0,PSET
	defb 0c2h	;828d
	defb 000h
l12_fin:
l13:	defw l13_fin,13		;828f   13
	defb 043h,024h,0efh,022h,04dh,041h,050h,022h,0f1h,049h,024h,0f1h,022h,02eh,04dh,041h,050h,022h,03ah	;8293   C$="MAP"+I$+".MAP":
	defb 0d6h,020h,043h,024h,020h,0d9h,020h,028h,01ch,048h,001h,02ch,011h,029h,02ch,011h,02ch,0c2h	;82a6   COPY C$ TO (328,0),0,PSET
	defb 000h
l13_fin:
l14:	defw l14_fin,14		;82b9   14
	defb 0afh,020h,028h,01ch,048h,001h,02ch,00fh,054h,029h,0f2h,028h,01ch,0c0h,001h,02ch,00fh,054h,029h,02ch,015h	;82bd   LINE (328,84)-(448,84),4
	defb 000h
l14_fin:
l15:	defw l15_fin,15		;82d3   15
	defb 0d6h,020h,022h,066h,06fh,06eh,074h,02eh,064h,061h,074h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,012h,02ch,0c2h	;82d7   COPY "font.dat" TO (0,0),1,PSET
	defb 000h
l15_fin:

; El mapa a la VRAM (0xF000), y donde va la ventana: columna 48, linea 27
l52:	defw l52_fin,52		;82f0   52
	defb 097h,020h,0ddh,0efh,00ch,050h,0ddh	;82f4   DEF USR=&HDD50
	defb 000h
l52_fin:
l54:	defw l54_fin,54		;82fc   54
	defb 043h,024h,0efh,022h,04dh,041h,050h,022h,0f1h,049h,024h,0f1h,022h,02eh,044h,041h,054h,022h,03ah	;8300   C$="MAP"+I$+".DAT":
	defb 0cfh,020h,043h,024h,02ch,053h	;8313   BLOAD C$,S
	defb 000h
l54_fin:
l56:	defw l56_fin,56		;831a   56
	defb 098h,020h,00ch,06ch,0ddh,02ch,00fh,01bh	;831e   POKE &HDD6C,27
	defb 000h
l56_fin:
l58:	defw l58_fin,58		;8327   58
	defb 098h,020h,00ch,06ah,0ddh,02ch,00fh,030h	;832b   POKE &HDD6A,48
	defb 000h
l58_fin:

; Los recuadros negros y la primera vista: la casilla 1,1
l60:	defw l60_fin,60		;8334   60
	defb 0afh,020h,028h,00fh,00fh,02ch,00fh,088h,029h,0f2h,028h,00fh,0f6h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h	;8338   LINE (15,136)-(246,211),1,BF
	defb 000h
l60_fin:
l62:	defw l62_fin,62		;834f   62
	defb 0afh,020h,028h,00fh,0fah,02ch,00fh,060h,029h,0f2h,028h,01ch,0ech,001h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h	;8353   LINE (250,96)-(492,211),1,BF
	defb 000h
l62_fin:
l64:	defw l64_fin,64		;836b   64
	defb 0afh,020h,028h,00fh,0d6h,02ch,00fh,01eh,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,029h,029h,02ch,012h,02ch,042h,046h	;836f   LINE (214,30)-(310,41),1,BF
	defb 000h
l64_fin:
l66:	defw l66_fin,66		;8387   66
	defb 0afh,020h,028h,00fh,0d6h,02ch,00fh,02eh,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,041h,029h,02ch,012h,02ch,042h,046h	;838b   LINE (214,46)-(310,65),1,BF
	defb 000h
l66_fin:
l68:	defw l68_fin,68		;83a3   68
	defb 0afh,020h,028h,00fh,0d6h,02ch,00fh,046h,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,051h,029h,02ch,012h,02ch,042h,046h	;83a7   LINE (214,70)-(310,81),1,BF
	defb 000h
l68_fin:
l72:	defw l72_fin,72		;83bf   72
	defb 049h,0efh,0ddh,028h,019h,029h	;83c3   I=USR(8)
	defb 000h
l72_fin:

; Avisa: en el modo trampas, la tecla / del teclado numerico ayuda
l90:	defw l90_fin,90		;83ca   90
	defb 0cdh,0b7h,0efh,013h	;83ce   MAXFILES=2
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;83d3   100
	defb 0b0h,020h,022h,067h,072h,070h,03ah,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h	;83d7   OPEN "grp:" FOR OUTPUT AS #1
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;83eb   110
	defb 0c2h,020h,028h,01ch,002h,001h,02ch,00fh,068h,029h,03ah	;83ef   PSET (258,104):
	defb 091h,020h,023h,012h,02ch,022h,0b6h,0ddh,0c6h,0ddh,0b8h,0deh,020h,0d3h,0b0h,0c4h,0deh,020h,0c3h,0deh,0cah,022h,03ah	;83fa   PRINT #1,"カンニンク゛ モート゛ テ゛ハ":
	defb 0c2h,020h,028h,01ch,002h,001h,02ch,00fh,070h,029h,03ah	;8411   PSET (258,112):
	defb 091h,020h,023h,012h,02ch,022h,0d2h,0b2h,0dah,0b2h,020h,0c9h,020h,0c4h,0b7h,020h,0c6h,022h,03ah	;841c   PRINT #1,"メイレイ ノ トキ ニ":
	defb 0c2h,020h,028h,01ch,002h,001h,02ch,00fh,078h,029h,03ah	;842f   PSET (258,120):
	defb 091h,020h,023h,012h,02ch,022h,0c3h,0ddh,020h,0b7h,0b0h,020h,0c9h,020h,05bh,02fh,05dh,020h,0b7h,0b0h,020h,0a6h,020h,0b5h	;843a   PRINT #1,"テン キー ノ [/] キー ヲ オシテ !"
	defb 0bch,0c3h,020h,021h,022h	;8452
	defb 000h
l110_fin:
;     En el modo de hacer trampas,
;     al dar las ordenes,
;     pulsa la tecla / del teclado numerico!

; Las tablas. A son los doce pelotones propios y B hasta 25 enemigos, con diez datos cada uno: 0 carga completa, 1 cargas que quedan, 2 clavado (1 por bajas, 2 por orden), 3 orden, 4 hombres, 5 y 6 casilla, 7 hay enemigos en la misma casilla, 8 acciones gastadas, 9 a la vista del otro
l60606:	defw l60606_fin,60606		;8458   60606
	defb 0ach,020h,041h,0f2h,054h	;845c   DEFINT A-T
	defb 000h
l60606_fin:
l60607:	defw l60607_fin,60607		;8462   60607
	defb 086h,020h,041h,028h,00fh,00bh,02ch,01ah,029h,02ch,042h,028h,00fh,018h,02ch,01ah,029h,02ch,041h,024h,028h,00fh,00bh,029h	;8466   DIM A(11,9),B(24,9),A$(11),B$(24),C$(4),D(11),E(24),F(12,1),BC(5),CC(7)
	defb 02ch,042h,024h,028h,00fh,018h,029h,02ch,043h,024h,028h,015h,029h,02ch,044h,028h,00fh,00bh,029h,02ch,045h,028h,00fh,018h	;847e
	defb 029h,02ch,046h,028h,00fh,00ch,02ch,012h,029h,02ch,042h,043h,028h,016h,029h,02ch,043h,043h,028h,018h,029h	;8496
	defb 000h
l60607_fin:

; BC pasa de terreno a numero de color, y CC de ahi al color: llano negro, bosque verde, rio celeste, carretera roja, edificio morado; los propios van en blanco y los enemigos en azul
l60609:	defw l60609_fin,60609		;84ac   60609
	defb 042h,043h,028h,012h,029h,0efh,011h,03ah	;84b0   BC(1)=0:
	defb 042h,043h,028h,013h,029h,0efh,015h,03ah	;84b8   BC(2)=4:
	defb 042h,043h,028h,014h,029h,0efh,016h,03ah	;84c0   BC(3)=5:
	defb 042h,043h,028h,015h,029h,0efh,013h,03ah	;84c8   BC(4)=2:
	defb 042h,043h,028h,016h,029h,0efh,014h,03ah	;84d0   BC(5)=3:
	defb 043h,043h,028h,011h,029h,0efh,012h,03ah	;84d8   CC(0)=1:
	defb 043h,043h,028h,012h,029h,0efh,015h,03ah	;84e0   CC(1)=4:
	defb 043h,043h,028h,013h,029h,0efh,017h,03ah	;84e8   CC(2)=6:
	defb 043h,043h,028h,014h,029h,0efh,00fh,00dh,03ah	;84f0   CC(3)=13:
	defb 043h,043h,028h,015h,029h,0efh,013h,03ah	;84f9   CC(4)=2:
	defb 043h,043h,028h,016h,029h,0efh,018h,03ah	;8501   CC(5)=7:
	defb 043h,043h,028h,017h,029h,0efh,00fh,00ah,03ah	;8509   CC(6)=10:
	defb 043h,043h,028h,018h,029h,0efh,00fh,00fh	;8512   CC(7)=15
	defb 000h
l60609_fin:

; Los doce propios, todos con 10 cargas: el comandante (un hombre solo), nueve pelotones de fusileros y dos de ametralladoras, de cinco hombres
l60610:	defw l60610_fin,60610		;851b   60610
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh	;851f   FOR I=0 TO 11
	defb 000h
l60610_fin:
l60611:	defw l60611_fin,60611		;852a   60611
	defb 041h,028h,049h,02ch,011h,029h,0efh,00fh,00ah	;852e   A(I,0)=10
	defb 000h
l60611_fin:
l60612:	defw l60612_fin,60612		;8538   60612
	defb 041h,028h,049h,02ch,012h,029h,0efh,00fh,00ah	;853c   A(I,1)=10
	defb 000h
l60612_fin:
l60613:	defw l60613_fin,60613		;8546   60613
	defb 041h,028h,049h,02ch,013h,029h,0efh,011h,03ah	;854a   A(I,2)=0:
	defb 041h,028h,049h,02ch,014h,029h,0efh,011h	;8553   A(I,3)=0
	defb 000h
l60613_fin:
l60614:	defw l60614_fin,60614		;855c   60614
	defb 041h,028h,049h,02ch,015h,029h,0efh,016h,03ah	;8560   A(I,4)=5:
	defb 041h,024h,028h,049h,029h,0efh,022h,0bch,0ach,0b9h,0deh,0b7h,020h,022h,0f1h,0ffh,096h,028h,00fh,030h,0f1h,049h,029h,03ah	;8569   A$(I)="シャケ゛キ "+CHR$(48+I):
	defb 08bh,020h,049h,0efh,011h,020h,0dah	;8581   IF I=0 THEN
	defb 020h,041h,028h,049h,02ch,015h,029h,0efh,012h,03ah	;8588    A(I,4)=1:
	defb 041h,024h,028h,049h,029h,0efh,022h,0bch,0b7h,0b6h,0ddh,022h	;8592   A$(I)="シキカン"
	defb 000h
l60614_fin:
;     Fusileros; y, como orden, disparar
;     Comandante
l60615:	defw l60615_fin,60615		;859f   60615
	defb 08bh,020h,049h,0eeh,01ah,020h,0dah	;85a3   IF I>9 THEN
	defb 020h,041h,024h,028h,049h,029h,0efh,022h,0b7h,0b6h,0ddh,0bch,0deh,0adh,0b3h,020h,022h,0f1h,0ffh,096h,028h,00fh,030h,0f1h	;85aa    A$(I)="キカンシ゛ュウ "+CHR$(48+I-9)
	defb 049h,0f2h,01ah,029h	;85c2
	defb 000h
l60615_fin:
;     Ametralladora
l60616:	defw l60616_fin,60616		;85c7   60616
	defb 083h	;85cb   NEXT
	defb 000h
l60616_fin:

; Los nombres de las ordenes, tal como salen en la lista
l60617:	defw l60617_fin,60617		;85cd   60617
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,015h,03ah	;85d1   FOR I=0 TO 4:
	defb 087h,020h,043h,024h,028h,049h,029h,03ah	;85db   READ C$(I):
	defb 083h	;85e3   NEXT
	defb 000h
l60617_fin:
l60618:	defw l60618_fin,60618		;85e5   60618
	defb 084h,020h,022h,020h,0c5h,020h,0bch,020h,020h,022h,02ch,022h,0bbh,0b8h,0c3h,0b7h,020h,020h,022h,02ch,022h,0b9h,0b2h,0b6h	;85e9   DATA " ナ シ  ","サクテキ  ","ケイカイ  ","キョウコウ ","シャケ゛キ "
	defb 0b2h,020h,020h,022h,02ch,022h,0b7h,0aeh,0b3h,0bah,0b3h,020h,022h,02ch,022h,0bch,0ach,0b9h,0deh,0b7h,020h,022h	;8601
	defb 000h
l60618_fin:
;     Ninguna
;     Buscar al enemigo
;     Vigilar
;     Avance forzado
;     Fusileros; y, como orden, disparar

; Primera pregunta: cuentan los obstaculos en la linea de tiro? No, a medias o del todo
l60620:	defw l60620_fin,60620		;8618   60620
	defb 0c2h,020h,028h,00fh,018h,02ch,00fh,08ch,029h,02ch,011h,03ah	;861c   PSET (24,140),0:
	defb 091h,020h,023h,012h,02ch,022h,0bch,0beh,0ddh,0a5h,0bch,0ach,0beh,0ddh,020h,020h,0cah,020h,03fh,020h,022h	;8628   PRINT #1,"シセン・シャセン  ハ ? "
	defb 000h
l60620_fin:
;     Linea de vision y de tiro?
l60621:	defw l60621_fin,60621		;863e   60621
	defb 0c2h,020h,028h,00fh,018h,02ch,00fh,096h,029h,02ch,011h,03ah	;8642   PSET (24,150),0:
	defb 091h,020h,023h,012h,02ch,022h,04eh,03dh,0c5h,0bch,02ch,020h,04dh,03dh,035h,030h,025h,02ch,020h,059h,03dh,0b2h,0dah,0d9h	;864e   PRINT #1,"N=ナシ, M=50%, Y=イレル"
	defb 022h	;8666
	defb 000h
l60621_fin:
;     N: no; M: al 50 %; Y: si
l60622:	defw l60622_fin,60622		;8668   60622
	defb 08dh,020h,00eh,006h,0edh	;866c   GOSUB 60678
	defb 000h
l60622_fin:
l60623:	defw l60623_fin,60623		;8672   60623
	defb 08bh,020h,049h,024h,0efh,022h,04eh,022h,020h,0f7h,020h,049h,024h,0efh,022h,06eh,022h,020h,0dah	;8676   IF I$="N" OR I$="n" THEN
	defb 020h,04ch,044h,0efh,011h,03ah	;8689    LD=0:
	defb 089h,020h,00eh,0d3h,0ech	;868f   GOTO 60627
	defb 000h
l60623_fin:
l60624:	defw l60624_fin,60624		;8695   60624
	defb 08bh,020h,049h,024h,0efh,022h,059h,022h,020h,0f7h,020h,049h,024h,0efh,022h,079h,022h,020h,0dah	;8699   IF I$="Y" OR I$="y" THEN
	defb 020h,04ch,044h,0efh,013h,03ah	;86ac    LD=2:
	defb 089h,020h,00eh,0d3h,0ech	;86b2   GOTO 60627
	defb 000h
l60624_fin:
l60625:	defw l60625_fin,60625		;86b8   60625
	defb 08bh,020h,049h,024h,0efh,022h,04dh,022h,020h,0f7h,020h,049h,024h,0efh,022h,06dh,022h,020h,0dah	;86bc   IF I$="M" OR I$="m" THEN
	defb 020h,04ch,044h,0efh,012h,03ah	;86cf    LD=1:
	defb 089h,020h,00eh,0d3h,0ech	;86d5   GOTO 60627
	defb 000h
l60625_fin:
l60626:	defw l60626_fin,60626		;86db   60626
	defb 089h,020h,00eh,0ceh,0ech	;86df   GOTO 60622
	defb 000h
l60626_fin:

; Segunda: con trampas (se puede ver al enemigo) o combate real. ZZ es lo probable que es que te vean al disparar en grupo: 60 u 85 de cada cien
l60627:	defw l60627_fin,60627		;86e5   60627
	defb 0c2h,020h,028h,00fh,018h,02ch,00fh,08ch,029h,02ch,011h,03ah	;86e9   PSET (24,140),0:
	defb 091h,020h,023h,012h,02ch,022h,0b9h,0deh,0b0h,0d1h,020h,0dah,0cdh,0deh,0d9h,020h,0cah,020h,03fh,020h,022h	;86f5   PRINT #1,"ケ゛ーム レヘ゛ル ハ ? "
	defb 000h
l60627_fin:
;     Nivel de juego?
l60628:	defw l60628_fin,60628		;870b   60628
	defb 0c2h,020h,028h,00fh,018h,02ch,00fh,096h,029h,02ch,011h,03ah	;870f   PSET (24,150),0:
	defb 091h,020h,023h,012h,02ch,022h,04ch,03dh,0b6h,0ddh,0c6h,0ddh,0b8h,0deh,020h,02ch,020h,048h,03dh,0bch,0deh,0afh,0beh,0ddh	;871b   PRINT #1,"L=カンニンク゛ , H=シ゛ッセン"
	defb 022h	;8733
	defb 000h
l60628_fin:
;     L: haciendo trampas; H: combate real
l60629:	defw l60629_fin,60629		;8735   60629
	defb 08dh,020h,00eh,006h,0edh	;8739   GOSUB 60678
	defb 000h
l60629_fin:
l60630:	defw l60630_fin,60630		;873f   60630
	defb 08bh,020h,049h,024h,0efh,022h,04ch,022h,020h,0f7h,020h,049h,024h,0efh,022h,06ch,022h,020h,0dah	;8743   IF I$="L" OR I$="l" THEN
	defb 020h,046h,046h,0efh,012h,03ah	;8756    FF=1:
	defb 05ah,05ah,0efh,01dh,040h,060h,000h,000h,03ah	;875c   ZZ=.6:
	defb 089h,020h,00eh,0dch,0ech	;8765   GOTO 60636
	defb 000h
l60630_fin:
l60631:	defw l60631_fin,60631		;876b   60631
	defb 08bh,020h,049h,024h,0efh,022h,048h,022h,020h,0f7h,020h,049h,024h,0efh,022h,068h,022h,020h,0dah	;876f   IF I$="H" OR I$="h" THEN
	defb 020h,046h,046h,0efh,011h,03ah	;8782    FF=0:
	defb 05ah,05ah,0efh,01dh,040h,085h,000h,000h,03ah	;8788   ZZ=.85:
	defb 089h,020h,00eh,0d9h,0ech	;8791   GOTO 60633
	defb 000h
l60631_fin:
l60632:	defw l60632_fin,60632		;8797   60632
	defb 089h,020h,00eh,0d5h,0ech	;879b   GOTO 60629
	defb 000h
l60632_fin:

; Solo en combate real: trece minas, cada una cerca de la casilla 12,8 (seis de cada diez) o de la 27,18, a siete como mucho
l60633:	defw l60633_fin,60633		;87a1   60633
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ch,03ah	;87a5   FOR I=0 TO 12:
	defb 04ah,0efh,00fh,00ch,03ah	;87b0   J=12:
	defb 04bh,0efh,019h,03ah	;87b5   K=8:
	defb 08bh,020h,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,060h,000h,000h,020h,0dah	;87b9   IF RND(1)>.6 THEN
	defb 020h,04ah,0efh,00fh,01bh,03ah	;87c8    J=27:
	defb 04bh,0efh,00fh,012h	;87ce   K=18
	defb 000h
l60633_fin:
l60634:	defw l60634_fin,60634		;87d3   60634
	defb 046h,028h,049h,02ch,011h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00fh,0f2h,018h,029h,0f1h,04ah,03ah	;87d7   F(I,0)=INT(RND(1)*15-7)+J:
	defb 046h,028h,049h,02ch,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00fh,0f2h,018h,029h,0f1h,04bh	;87ef   F(I,1)=INT(RND(1)*15-7)+K
	defb 000h
l60634_fin:
l60635:	defw l60635_fin,60635		;8807   60635
	defb 083h	;880b   NEXT
	defb 000h
l60635_fin:

; Tercera: el nivel del enemigo, del 1 al 9. Tendra 5 pelotones mas dos por nivel, y a veces uno mas, sin contar al comandante
l60636:	defw l60636_fin,60636		;880d   60636
	defb 0c2h,020h,028h,00fh,018h,02ch,00fh,08ch,029h,02ch,011h,03ah	;8811   PSET (24,140),0:
	defb 091h,020h,023h,012h,02ch,022h,0c3h,0b7h,020h,0c9h,020h,0dah,0cdh,0deh,0d9h,020h,0cah,020h,03fh,020h,022h	;881d   PRINT #1,"テキ ノ レヘ゛ル ハ ? "
	defb 000h
l60636_fin:
;     Nivel del enemigo?
l60637:	defw l60637_fin,60637		;8833   60637
	defb 0c2h,020h,028h,00fh,018h,02ch,00fh,096h,029h,02ch,011h,03ah	;8837   PSET (24,150),0:
	defb 091h,020h,023h,012h,02ch,022h,031h,03dh,04ch,06fh,077h,020h,02ch,020h,039h,03dh,048h,069h,067h,068h,020h,031h,02dh,039h	;8843   PRINT #1,"1=Low , 9=High 1-9"
	defb 022h	;885b
	defb 000h
l60637_fin:
;     1 el mas bajo, 9 el mas alto
l60638:	defw l60638_fin,60638		;885d   60638
	defb 08dh,020h,00eh,006h,0edh	;8861   GOSUB 60678
	defb 000h
l60638_fin:
l60639:	defw l60639_fin,60639		;8867   60639
	defb 08bh,020h,049h,024h,0f0h,022h,031h,022h,020h,0f7h,020h,049h,024h,0eeh,022h,039h,022h,020h,0dah	;886b   IF I$<"1" OR I$>"9" THEN
	defb 020h,00eh,0deh,0ech	;887e    60638
	defb 000h
l60639_fin:
l60640:	defw l60640_fin,60640		;8883   60640
	defb 046h,04ch,0efh,0ffh,094h,028h,049h,024h,029h	;8887   FL=VAL(I$)
	defb 000h
l60640_fin:
l60641:	defw l60641_fin,60641		;8891   60641
	defb 046h,04dh,0efh,016h,0f1h,013h,0f3h,046h,04ch,0f1h,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h	;8895   FM=5+2*FL+INT(RND(1)*2)
	defb 000h
l60641_fin:
l60642:	defw l60642_fin,60642		;88ab   60642
	defb 08dh,020h,00eh,009h,0edh	;88af   GOSUB 60681
	defb 000h
l60642_fin:

; Mas o menos dos de cada tres seran fusileros; el resto, ametralladoras
l60643:	defw l60643_fin,60643		;88b5   60643
	defb 04bh,0efh,0ffh,085h,028h,046h,04dh,0f3h,013h,0f4h,014h,029h,0f1h,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f2h	;88b9   K=INT(FM*2/3)+INT(RND(1)*5-2):
	defb 013h,029h,03ah	;88d1
	defb 08bh,020h,04bh,0f0h,012h,020h,0dah	;88d4   IF K<1 THEN
	defb 020h,04bh,0efh,012h,020h	;88db    K=1 
	defb 03ah,0a1h,020h,08bh,020h,04bh,0eeh,046h,04dh,020h,0dah	;88e0   ELSE IF K>FM THEN
	defb 020h,04bh,0efh,046h,04dh,0f2h,012h	;88eb    K=FM-1
	defb 000h
l60643_fin:

; Los enemigos: el comandante es el 0
l60644:	defw l60644_fin,60644		;88f3   60644
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,046h,04dh	;88f7   FOR I=0 TO FM
	defb 000h
l60644_fin:
l60645:	defw l60645_fin,60645		;8902   60645
	defb 042h,028h,049h,02ch,011h,029h,0efh,00fh,00ah	;8906   B(I,0)=10
	defb 000h
l60645_fin:
l60646:	defw l60646_fin,60646		;8910   60646
	defb 042h,028h,049h,02ch,012h,029h,0efh,00fh,00ah	;8914   B(I,1)=10
	defb 000h
l60646_fin:
l60647:	defw l60647_fin,60647		;891e   60647
	defb 042h,028h,049h,02ch,013h,029h,0efh,011h,03ah	;8922   B(I,2)=0:
	defb 042h,028h,049h,02ch,014h,029h,0efh,011h	;892b   B(I,3)=0
	defb 000h
l60647_fin:
l60648:	defw l60648_fin,60648		;8934   60648
	defb 042h,028h,049h,02ch,015h,029h,0efh,016h,03ah	;8938   B(I,4)=5:
	defb 042h,024h,028h,049h,029h,0efh,022h,0bch,0ach,0b9h,0deh,0b7h,020h,022h,0f1h,0ffh,096h,028h,00fh,040h,0f1h,049h,029h,03ah	;8941   B$(I)="シャケ゛キ "+CHR$(64+I):
	defb 08bh,020h,049h,0efh,011h,020h,0dah	;8959   IF I=0 THEN
	defb 020h,042h,028h,049h,02ch,015h,029h,0efh,012h,03ah	;8960    B(I,4)=1:
	defb 042h,024h,028h,049h,029h,0efh,022h,0bch,0b7h,0b6h,0ddh,022h	;896a   B$(I)="シキカン"
	defb 000h
l60648_fin:
;     Fusileros; y, como orden, disparar
;     Comandante
l60649:	defw l60649_fin,60649		;8977   60649
	defb 08bh,020h,049h,0eeh,04bh,020h,0dah	;897b   IF I>K THEN
	defb 020h,042h,024h,028h,049h,029h,0efh,022h,0b7h,0b6h,0ddh,0bch,0deh,0adh,0b3h,020h,022h,0f1h,0ffh,096h,028h,00fh,040h,0f1h	;8982    B$(I)="キカンシ゛ュウ "+CHR$(64+I-K)
	defb 049h,0f2h,04bh,029h	;899a
	defb 000h
l60649_fin:
;     Ametralladora
l60650:	defw l60650_fin,60650		;899f   60650
	defb 083h	;89a3   NEXT
	defb 000h
l60650_fin:

; Cuarta: como se entra. 1 concentrados, 2 en paracaidas, 3 infiltrados
l60651:	defw l60651_fin,60651		;89a5   60651
	defb 08dh,020h,00eh,009h,0edh,03ah	;89a9   GOSUB 60681:
	defb 0c2h,020h,028h,00fh,018h,02ch,00fh,08ch,029h,02ch,011h,03ah	;89af   PSET (24,140),0:
	defb 091h,020h,023h,012h,02ch,022h,05bh,031h,05dh,0bch,0adh,0b3h,0c1h,0adh,0b3h,02ch,05bh,032h,05dh,0b8h,0b3h,0c3h,0b2h,02ch	;89bb   PRINT #1,"[1]シュウチュウ,[2]クウテイ,[3]シントウ"
	defb 05bh,033h,05dh,0bch,0ddh,0c4h,0b3h,022h	;89d3
	defb 000h
l60651_fin:
;     [1] Concentrados, [2] paracaidistas, [3] infiltrados
l60652:	defw l60652_fin,60652		;89dc   60652
	defb 08dh,020h,00eh,006h,0edh,03ah	;89e0   GOSUB 60678:
	defb 08bh,020h,049h,024h,0f0h,022h,031h,022h,020h,0f7h,020h,049h,024h,0eeh,022h,033h,022h,020h,0dah	;89e6   IF I$<"1" OR I$>"3" THEN
	defb 020h,00eh,0ech,0ech	;89f9    60652
	defb 000h
l60652_fin:

; Los paracaidistas caen de la fila 25 para abajo; los infiltrados, de la 31
l60653:	defw l60653_fin,60653		;89fe   60653
	defb 08dh,020h,00eh,009h,0edh,03ah	;8a02   GOSUB 60681:
	defb 08bh,020h,049h,024h,0efh,022h,031h,022h,020h,0dah	;8a08   IF I$="1" THEN
	defb 020h,00eh,0f9h,0ech	;8a12    60665
	defb 000h
l60653_fin:
l60654:	defw l60654_fin,60654		;8a17   60654
	defb 08bh,020h,049h,024h,0efh,022h,033h,022h,020h,0dah	;8a1b   IF I$="3" THEN
	defb 020h,04ah,0efh,00fh,01fh,03ah	;8a25    J=31:
	defb 089h,020h,00eh,0f0h,0ech	;8a2b   GOTO 60656
	defb 000h
l60654_fin:
l60655:	defw l60655_fin,60655		;8a31   60655
	defb 04ah,0efh,00fh,019h	;8a35   J=25
	defb 000h
l60655_fin:

; Una casilla al azar, entre las columnas 7 y 30. Si no es rio, ahi se queda
l60656:	defw l60656_fin,60656		;8a3a   60656
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh	;8a3e   FOR I=0 TO 11
	defb 000h
l60656_fin:
l60657:	defw l60657_fin,60657		;8a49   60657
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,028h,00fh,025h,0f2h,04ah,029h,029h,0f1h,04ah,03ah	;8a4d   Y=INT(RND(1)*(37-J))+J:
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,018h,0f1h,018h,029h	;8a62   X=INT(RND(1)*24+7)
	defb 000h
l60657_fin:
l60658:	defw l60658_fin,60658		;8a73   60658
	defb 08bh,020h,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,058h,0f2h,012h,029h,0f0h,0eeh	;8a77   IF VPEEK(&HF000+(Y-1)*36+X-1)<>3 THEN
	defb 014h,020h,0dah	;8a8f
	defb 020h,041h,028h,049h,02ch,016h,029h,0efh,058h,03ah	;8a92    A(I,5)=X:
	defb 041h,028h,049h,02ch,017h,029h,0efh,059h,03ah	;8a9c   A(I,6)=Y:
	defb 089h,020h,00eh,0f8h,0ech	;8aa5   GOTO 60664
	defb 000h
l60658_fin:

; En el rio, los infiltrados prueban otra vez sin mas
l60659:	defw l60659_fin,60659		;8aab   60659
	defb 08bh,020h,049h,024h,0efh,022h,033h,022h,020h,0dah	;8aaf   IF I$="3" THEN
	defb 020h,00eh,0f1h,0ech	;8ab9    60657
	defb 000h
l60659_fin:

; Los paracaidistas, no: el enemigo puede verlos y, la mitad de las veces, se pierde un hombre; luego se vuelve a tirar. El comandante, que va solo, puede morir antes de empezar
l60660:	defw l60660_fin,60660		;8abe   60660
	defb 08bh,020h,059h,0f0h,00fh,022h,020h,0f6h,020h,0ffh,088h,028h,012h,029h,0f0h,05ah,05ah,020h,0dah	;8ac2   IF Y<34 AND RND(1)<ZZ THEN
	defb 020h,041h,028h,049h,02ch,01ah,029h,0efh,012h	;8ad5    A(I,9)=1
	defb 000h
l60660_fin:
l60661:	defw l60661_fin,60661		;8adf   60661
	defb 08bh,020h,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,020h,0dah	;8ae3   IF RND(1)>.5 THEN
	defb 020h,00eh,0f1h,0ech	;8af2    60657
	defb 000h
l60661_fin:
l60662:	defw l60662_fin,60662		;8af7   60662
	defb 0c2h,020h,028h,00fh,018h,02ch,00fh,08ch,029h,02ch,011h,03ah	;8afb   PSET (24,140),0:
	defb 091h,020h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,022h,020h,0c6h,020h,0cbh,0b6h,0deh,0b2h,020h,021h,022h,03ah	;8b07   PRINT #1,A$(I);" ニ ヒカ゛イ !":
	defb 041h,028h,049h,02ch,015h,029h,0efh,041h,028h,049h,02ch,015h,029h,0f2h,012h,03ah	;8b1e   A(I,4)=A(I,4)-1:
	defb 0c0h,03ah	;8b2e   BEEP:
	defb 08dh,020h,00eh,009h,0edh,03ah	;8b30   GOSUB 60681:
	defb 08dh,020h,00eh,009h,0edh	;8b36   GOSUB 60681
	defb 000h
l60662_fin:
;     : bajas!
l60663:	defw l60663_fin,60663		;8b3c   60663
	defb 08bh,020h,041h,028h,049h,02ch,015h,029h,0f0h,012h,020h,0dah	;8b40   IF A(I,4)<1 THEN
	defb 020h,082h,020h,04bh,0efh,011h,020h,0d9h,020h,01ah,03ah	;8b4c    FOR K=0 TO 9:
	defb 041h,028h,049h,02ch,04bh,029h,0efh,011h,03ah	;8b57   A(I,K)=0:
	defb 083h,03ah	;8b60   NEXT:
	defb 089h,020h,00eh,0f8h,0ech,020h	;8b62   GOTO 60664 
	defb 03ah,0a1h,020h,00eh,0f1h,0ech	;8b68   ELSE 60657
	defb 000h
l60663_fin:

; El siguiente
l60664:	defw l60664_fin,60664		;8b6f   60664
	defb 083h,03ah	;8b73   NEXT:
	defb 089h,020h,00eh,0fdh,0ech	;8b75   GOTO 60669
	defb 000h
l60664_fin:

; Concentrados: abajo a la derecha, cada uno en su sitio fijo
l60665:	defw l60665_fin,60665		;8b7b   60665
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh	;8b7f   FOR I=0 TO 11
	defb 000h
l60665_fin:
l60666:	defw l60666_fin,60666		;8b8a   60666
	defb 087h,020h,041h,028h,049h,02ch,016h,029h,02ch,041h,028h,049h,02ch,017h,029h	;8b8e   READ A(I,5),A(I,6)
	defb 000h
l60666_fin:
l60667:	defw l60667_fin,60667		;8b9e   60667
	defb 083h	;8ba2   NEXT
	defb 000h
l60667_fin:
l60668:	defw l60668_fin,60668		;8ba4   60668
	defb 084h,020h,033h,031h,02ch,033h,034h,02ch,033h,032h,02ch,033h,034h,02ch,033h,033h,02ch,033h,034h,02ch,033h,031h,02ch,033h	;8ba8   DATA 31,34,32,34,33,34,31,35,32,35,33,35,32,36,33,36,34,34,35,34,35,35,36,36
	defb 035h,02ch,033h,032h,02ch,033h,035h,02ch,033h,033h,02ch,033h,035h,02ch,033h,032h,02ch,033h,036h,02ch,033h,033h,02ch,033h	;8bc0
	defb 036h,02ch,033h,034h,02ch,033h,034h,02ch,033h,035h,02ch,033h,034h,02ch,033h,035h,02ch,033h,035h,02ch,033h,036h,02ch,033h	;8bd8
	defb 036h	;8bf0
	defb 000h
l60668_fin:

; El enemigo: su comandante, en el cuartel; los cuatro primeros pelotones, a una casilla como mucho; y los demas, al azar entre las casillas 10 y 27, sin caer al rio
l60669:	defw l60669_fin,60669		;8bf2   60669
	defb 054h,055h,0efh,011h,03ah	;8bf6   TU=0:
	defb 04dh,058h,0efh,0ffh,097h,028h,00ch,02eh,0ddh,029h,03ah	;8bfb   MX=PEEK(&HDD2E):
	defb 04dh,059h,0efh,0ffh,097h,028h,00ch,02fh,0ddh,029h,03ah	;8c06   MY=PEEK(&HDD2F):
	defb 04dh,046h,0efh,011h	;8c11   MF=0
	defb 000h
l60669_fin:
l60670:	defw l60670_fin,60670		;8c16   60670
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,046h,04dh,03ah	;8c1a   FOR I=0 TO FM:
	defb 08bh,020h,049h,0efh,011h,020h,0dah	;8c25   IF I=0 THEN
	defb 020h,058h,0efh,04dh,058h,03ah	;8c2c    X=MX:
	defb 059h,0efh,04dh,059h,03ah	;8c32   Y=MY:
	defb 089h,020h,00eh,002h,0edh	;8c37   GOTO 60674
	defb 000h
l60670_fin:
l60671:	defw l60671_fin,60671		;8c3d   60671
	defb 08bh,020h,049h,0f0h,016h,020h,0dah	;8c41   IF I<5 THEN
	defb 020h,058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,029h,0f2h,012h,0f1h,04dh,058h,03ah	;8c48    X=INT(RND(1)*3)-1+MX:
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,029h,0f2h,012h,0f1h,04dh,059h,03ah	;8c5c   Y=INT(RND(1)*3)-1+MY:
	defb 089h,020h,00eh,001h,0edh	;8c6f   GOTO 60673
	defb 000h
l60671_fin:
l60672:	defw l60672_fin,60672		;8c75   60672
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,012h,029h,0f1h,00fh,00ah,03ah	;8c79   X=INT(RND(1)*18)+10:
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,012h,029h,0f1h,00fh,00ah	;8c8b   Y=INT(RND(1)*18)+10
	defb 000h
l60672_fin:
l60673:	defw l60673_fin,60673		;8c9d   60673
	defb 08bh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,058h,0f2h,012h,029h,0efh,014h,020h	;8ca1   IFVPEEK(&HF000+(Y-1)*36+X-1)=3 THEN
	defb 0dah	;8cb9
	defb 020h,00eh,000h,0edh	;8cba    60672
	defb 000h
l60673_fin:
l60674:	defw l60674_fin,60674		;8cbf   60674
	defb 042h,028h,049h,02ch,016h,029h,0efh,058h,03ah	;8cc3   B(I,5)=X:
	defb 042h,028h,049h,02ch,017h,029h,0efh,059h	;8ccc   B(I,6)=Y
	defb 000h
l60674_fin:
l60675:	defw l60675_fin,60675		;8cd5   60675
	defb 083h	;8cd9   NEXT
	defb 000h
l60675_fin:

; Pinta la ventana de abajo a la derecha y los puntos blancos de los propios
l60676:	defw l60676_fin,60676		;8cdb   60676
	defb 048h,058h,0efh,00fh,00ah,03ah	;8cdf   HX=10:
	defb 048h,059h,0efh,00fh,00ah,03ah	;8ce5   HY=10:
	defb 049h,058h,0efh,019h,03ah	;8ceb   IX=8:
	defb 049h,059h,0efh,019h,03ah	;8cf0   IY=8:
	defb 08dh,020h,00eh,049h,0edh,03ah	;8cf5   GOSUB 60745:
	defb 045h,046h,0efh,012h,03ah	;8cfb   EF=1:
	defb 08dh,020h,00eh,018h,0edh,03ah	;8d00   GOSUB 60696:
	defb 045h,046h,0efh,011h	;8d06   EF=0
	defb 000h
l60676_fin:

; Lo guarda todo en DATA, dice donde esta el cuartel enemigo y pasa a MAIN
l60677:	defw l60677_fin,60677		;8d0b   60677
	defb 08dh,020h,00eh,048h,0eeh,03ah	;8d0f   GOSUB 61000:
	defb 0c2h,020h,028h,00fh,010h,02ch,00fh,08ch,029h,02ch,011h,03ah	;8d15   PSET (16,140),0:
	defb 091h,020h,023h,012h,02ch,022h,04ch,06fh,061h,064h,069h,06eh,067h,020h,04dh,061h,069h,06eh,020h,050h,072h,06fh,067h,072h	;8d21   PRINT #1,"Loading Main Program":
	defb 061h,06dh,022h,03ah	;8d39
	defb 0c2h,020h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;8d3d   PSET (16,156):
	defb 091h,020h,023h,012h,02ch,022h,0c3h,0b7h,020h,0bch,0dah,0b2h,0cch,0deh,020h,0cah,022h,03ah	;8d47   PRINT #1,"テキ シレイフ゛ ハ":
	defb 0c2h,020h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;8d59   PSET (16,164):
	defb 091h,020h,023h,012h,02ch,022h,058h,03dh,022h,03bh,04dh,058h,03bh,022h,020h,059h,03dh,022h,03bh,04dh,059h,03ah	;8d63   PRINT #1,"X=";MX;" Y=";MY:
	defb 08ah,020h,022h,04dh,041h,049h,04eh,022h	;8d79   RUN "MAIN"
	defb 000h
l60677_fin:
;     Cargando el programa principal
;     El cuartel enemigo esta en

; Espera una tecla, gastando numeros al azar, y pita
l60678:	defw l60678_fin,60678		;8d82   60678
	defb 049h,024h,0efh,0ech,03ah	;8d86   I$=INKEY$:
	defb 08bh,020h,049h,024h,0f0h,0eeh,022h,022h,020h,0dah	;8d8b   IF I$<>"" THEN
	defb 020h,00eh,006h,0edh	;8d95    60678
	defb 000h
l60678_fin:
l60679:	defw l60679_fin,60679		;8d9a   60679
	defb 049h,024h,0efh,0ech,03ah	;8d9e   I$=INKEY$:
	defb 044h,055h,0efh,0ffh,088h,028h,012h,029h,03ah	;8da3   DU=RND(1):
	defb 08bh,020h,049h,024h,0efh,022h,022h,020h,0dah	;8dac   IF I$="" THEN
	defb 020h,00eh,007h,0edh	;8db5    60679
	defb 000h
l60679_fin:
l60680:	defw l60680_fin,60680		;8dba   60680
	defb 0c0h,03ah	;8dbe   BEEP:
	defb 08eh	;8dc0   RETURN
	defb 000h
l60680_fin:

; Borra el recuadro de los mensajes
l60681:	defw l60681_fin,60681		;8dc2   60681
	defb 0afh,020h,028h,00fh,00fh,02ch,00fh,088h,029h,0f2h,028h,00fh,0f6h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h,03ah	;8dc6   LINE (15,136)-(246,211),1,BF:
	defb 08eh	;8ddd   RETURN
	defb 000h
l60681_fin:

; La ventana: su marco en el plano, las coordenadas, el terreno (con el codigo maquina) y encima los propios, con su letra, y los enemigos vistos, con un asterisco
l60682:	defw l60682_fin,60682		;8ddf   60682
	defb 08bh,020h,048h,058h,0efh,049h,058h,020h,0f6h,020h,048h,059h,0efh,049h,059h,020h,0dah	;8de3   IF HX=IX AND HY=IY THEN
	defb 020h,00eh,00fh,0edh,020h	;8df4    60687 
	defb 03ah,0a1h,020h,0afh,020h,028h,01ch,048h,001h,0f1h,028h,049h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,049h,059h,0f2h	;8df9   ELSE LINE (328+(IX-1)*10,(IY-1)*7)-(358+(IX-1)*10,21+(IY-1)*7),4,B
	defb 012h,029h,0f3h,018h,029h,0f2h,028h,01ch,066h,001h,0f1h,028h,049h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,00fh,015h,0f1h	;8e11
	defb 028h,049h,059h,0f2h,012h,029h,0f3h,018h,029h,02ch,015h,02ch,042h	;8e29
	defb 000h
l60682_fin:
l60683:	defw l60683_fin,60683		;8e37   60683
	defb 0afh,020h,028h,01ch,048h,001h,0f1h,028h,048h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,048h,059h,0f2h,012h,029h,0f3h	;8e3b   LINE (328+(HX-1)*10,(HY-1)*7)-(358+(HX-1)*10,21+(HY-1)*7),15,B
	defb 018h,029h,0f2h,028h,01ch,066h,001h,0f1h,028h,048h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,00fh,015h,0f1h,028h,048h,059h	;8e53
	defb 0f2h,012h,029h,0f3h,018h,029h,02ch,00fh,00fh,02ch,042h	;8e6b
	defb 000h
l60683_fin:
l60684:	defw l60684_fin,60684		;8e77   60684
	defb 0c2h,020h,028h,00fh,0dah,02ch,00fh,02fh,029h,02ch,011h,03ah	;8e7b   PSET (218,47),0:
	defb 091h,020h,023h,012h,02ch,0e4h,020h,022h,058h,03dh,020h,023h,023h,0b0h,023h,023h,022h,03bh,028h,048h,058h,0f2h,012h,029h	;8e87   PRINT #1,USING "X= ##ー##";(HX-1)*3+1,(HX-1)*3+9
	defb 0f3h,014h,0f1h,012h,02ch,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f1h,01ah	;8e9f
	defb 000h
l60684_fin:
l60685:	defw l60685_fin,60685		;8eaf   60685
	defb 0c2h,020h,028h,00fh,0dah,02ch,00fh,039h,029h,02ch,011h,03ah	;8eb3   PSET (218,57),0:
	defb 091h,020h,023h,012h,02ch,0e4h,020h,022h,059h,03dh,020h,023h,023h,0b0h,023h,023h,022h,03bh,028h,048h,059h,0f2h,012h,029h	;8ebf   PRINT #1,USING "Y= ##ー##";(HY-1)*3+1,(HY-1)*3+9
	defb 0f3h,014h,0f1h,012h,02ch,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f1h,01ah	;8ed7
	defb 000h
l60685_fin:
l60686:	defw l60686_fin,60686		;8ee7   60686
	defb 098h,020h,00ch,06fh,0ddh,02ch,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f1h,012h,03ah	;8eeb   POKE &HDD6F,(HY-1)*3+1:
	defb 098h,020h,00ch,06eh,0ddh,02ch,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f1h,012h,03ah	;8efc   POKE &HDD6E,(HX-1)*3+1:
	defb 097h,020h,0ddh,0efh,00ch,050h,0ddh,03ah	;8f0d   DEF USR=&HDD50:
	defb 044h,055h,0efh,0ddh,028h,019h,029h	;8f15   DU=USR(8)
	defb 000h
l60686_fin:
l60687:	defw l60687_fin,60687		;8f1d   60687
	defb 03ah,08fh,0e6h	;8f21   '
	defb 000h
l60687_fin:
l60688:	defw l60688_fin,60688		;8f25   60688
	defb 082h,020h,04ah,031h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;8f29   FOR J1=0 TO 11:
	defb 08bh,020h,041h,028h,04ah,031h,02ch,015h,029h,0f0h,012h,020h,0dah	;8f35   IF A(J1,4)<1 THEN
	defb 020h,00eh,012h,0edh	;8f42    60690
	defb 000h
l60688_fin:
l60689:	defw l60689_fin,60689		;8f47   60689
	defb 047h,047h,0efh,04ah,031h,03ah	;8f4b   GG=J1:
	defb 08dh,020h,00eh,051h,0edh	;8f51   GOSUB 60753
	defb 000h
l60689_fin:
l60690:	defw l60690_fin,60690		;8f57   60690
	defb 083h	;8f5b   NEXT
	defb 000h
l60690_fin:
l60691:	defw l60691_fin,60691		;8f5d   60691
	defb 082h,020h,04ah,031h,0efh,011h,020h,0d9h,020h,046h,04dh,03ah	;8f61   FOR J1=0 TO FM:
	defb 08bh,020h,042h,028h,04ah,031h,02ch,015h,029h,0f0h,012h,020h,0f7h,020h,042h,028h,04ah,031h,02ch,01ah,029h,0f0h,0eeh,012h	;8f6d   IF B(J1,4)<1 OR B(J1,9)<>1 THEN
	defb 020h,0dah	;8f85
	defb 020h,00eh,016h,0edh	;8f87    60694
	defb 000h
l60691_fin:
l60692:	defw l60692_fin,60692		;8f8c   60692
	defb 08bh,020h,042h,028h,04ah,031h,02ch,016h,029h,0f0h,04bh,058h,020h,0f7h,020h,042h,028h,04ah,031h,02ch,016h,029h,0eeh,04bh	;8f90   IF B(J1,5)<KX OR B(J1,5)>KX+8 OR B(J1,6)<KY OR B(J1,6)>KY+8 THEN
	defb 058h,0f1h,019h,020h,0f7h,020h,042h,028h,04ah,031h,02ch,017h,029h,0f0h,04bh,059h,020h,0f7h,020h,042h,028h,04ah,031h,02ch	;8fa8
	defb 017h,029h,0eeh,04bh,059h,0f1h,019h,020h,0dah	;8fc0
	defb 020h,00eh,016h,0edh	;8fc9    60694
	defb 000h
l60692_fin:
l60693:	defw l60693_fin,60693		;8fce   60693
	defb 0c2h,020h,028h,028h,042h,028h,04ah,031h,02ch,016h,029h,0f2h,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f2h,012h,029h,0f3h	;8fd2   PSET ((B(J1,5)-(HX-1)*3-1)*16+48,(B(J1,6)-(HY-1)*3-1)*12+27),0:
	defb 00fh,010h,0f1h,00fh,030h,02ch,028h,042h,028h,04ah,031h,02ch,017h,029h,0f2h,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f2h	;8fea
	defb 012h,029h,0f3h,00fh,00ch,0f1h,00fh,01bh,029h,02ch,011h,03ah	;9002
	defb 091h,020h,023h,012h,02ch,022h,02ah,022h	;900e   PRINT #1,"*"
	defb 000h
l60693_fin:
l60694:	defw l60694_fin,60694		;9017   60694
	defb 083h	;901b   NEXT
	defb 000h
l60694_fin:
l60695:	defw l60695_fin,60695		;901d   60695
	defb 08eh	;9021   RETURN
	defb 000h
l60695_fin:

; Los puntos blancos de los propios en el plano. INI solo usa esto
l60696:	defw l60696_fin,60696		;9023   60696
	defb 082h,020h,04ch,04fh,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;9027   FOR LO=0 TO 11:
	defb 08bh,020h,041h,028h,04ch,04fh,02ch,015h,029h,0f0h,012h,020h,0dah	;9033   IF A(LO,4)<1 THEN
	defb 020h,00eh,01bh,0edh	;9040    60699
	defb 000h
l60696_fin:
l60697:	defw l60697_fin,60697		;9045   60697
	defb 04ch,058h,0efh,041h,028h,04ch,04fh,02ch,016h,029h,03ah	;9049   LX=A(LO,5):
	defb 04ch,059h,0efh,041h,028h,04ch,04fh,02ch,017h,029h	;9054   LY=A(LO,6)
	defb 000h
l60697_fin:
l60698:	defw l60698_fin,60698		;905f   60698
	defb 04ch,043h,0efh,018h,03ah	;9063   LC=7:
	defb 08dh,020h,00eh,039h,0edh	;9068   GOSUB 60729
	defb 000h
l60698_fin:
l60699:	defw l60699_fin,60699		;906e   60699
	defb 083h,03ah	;9072   NEXT:
	defb 08bh,020h,045h,046h,0efh,012h,020h,0dah	;9074   IF EF=1 THEN
	defb 020h,08eh	;907c    RETURN
	defb 000h
l60699_fin:

; La ayuda, igual que la de MAIN. En INI no llega nadie: la unica llamada pone EF a 1 y vuelve antes
l60700:	defw l60700_fin,60700		;907f   60700
	defb 08bh,020h,046h,046h,0efh,011h,020h,0dah	;9083   IF FF=0 THEN
	defb 020h,00eh,021h,0edh	;908b    60705
	defb 000h
l60700_fin:
l60701:	defw l60701_fin,60701		;9090   60701
	defb 082h,020h,04ch,04fh,0efh,011h,020h,0d9h,020h,046h,04dh,03ah	;9094   FOR LO=0 TO FM:
	defb 08bh,020h,042h,028h,04ch,04fh,02ch,015h,029h,0f0h,012h,020h,0dah	;90a0   IF B(LO,4)<1 THEN
	defb 020h,00eh,020h,0edh	;90ad    60704
	defb 000h
l60701_fin:
l60702:	defw l60702_fin,60702		;90b2   60702
	defb 04ch,058h,0efh,042h,028h,04ch,04fh,02ch,016h,029h,03ah	;90b6   LX=B(LO,5):
	defb 04ch,059h,0efh,042h,028h,04ch,04fh,02ch,017h,029h	;90c1   LY=B(LO,6)
	defb 000h
l60702_fin:
l60703:	defw l60703_fin,60703		;90cc   60703
	defb 04ch,043h,0efh,012h,03ah	;90d0   LC=1:
	defb 08dh,020h,00eh,039h,0edh	;90d5   GOSUB 60729
	defb 000h
l60703_fin:
l60704:	defw l60704_fin,60704		;90db   60704
	defb 083h	;90df   NEXT
	defb 000h
l60704_fin:
l60705:	defw l60705_fin,60705		;90e1   60705
	defb 0c2h,020h,028h,00fh,0d6h,02ch,00fh,020h,029h,02ch,011h,03ah	;90e5   PSET (214,32),0:
	defb 091h,020h,023h,012h,02ch,022h,048h,069h,074h,020h,052h,065h,074h,020h,04bh,065h,079h,021h,022h	;90f1   PRINT #1,"Hit Ret Key!"
	defb 000h
l60705_fin:
;     Pulsa RETURN!
l60706:	defw l60706_fin,60706		;9105   60706
	defb 04fh,04fh,0efh,0f2h,012h,03ah	;9109   OO=-1:
	defb 082h,020h,04fh,049h,0efh,00fh,00bh,020h,0d9h,020h,011h,020h,0dch,020h,0f2h,012h,03ah	;910f   FOR OI=11 TO 0 STEP -1:
	defb 08bh,020h,041h,028h,04fh,049h,02ch,015h,029h,0eeh,011h,020h,0dah	;9120   IF A(OI,4)>0 THEN
	defb 020h,04fh,04fh,0efh,04fh,049h	;912d    OO=OI
	defb 000h
l60706_fin:
l60707:	defw l60707_fin,60707		;9134   60707
	defb 083h,03ah	;9138   NEXT:
	defb 08bh,020h,04fh,04fh,0efh,0f2h,012h,020h,0dah	;913a   IF OO=-1 THEN
	defb 020h,08eh	;9143    RETURN
	defb 000h
l60707_fin:
l60708:	defw l60708_fin,60708		;9146   60708
	defb 04ah,024h,0efh,0ech	;914a   J$=INKEY$
	defb 000h
l60708_fin:
l60709:	defw l60709_fin,60709		;914f   60709
	defb 08bh,020h,04ah,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9153   IF J$=CHR$(13) THEN
	defb 020h,00eh,032h,0edh	;9160    60722
	defb 000h
l60709_fin:
l60710:	defw l60710_fin,60710		;9165   60710
	defb 08bh,020h,04ah,024h,0eeh,022h,040h,022h,020h,0f6h,020h,04ah,024h,0f0h,022h,04dh,022h,020h,0dah	;9169   IF J$>"@" AND J$<"M" THEN
	defb 020h,08bh,020h,041h,028h,0ffh,095h,028h,04ah,024h,029h,0f2h,00fh,041h,02ch,015h,029h,0eeh,011h,020h,0dah	;917c    IF A(ASC(J$)-65,4)>0 THEN
	defb 020h,04fh,04fh,0efh,0ffh,095h,028h,04ah,024h,029h,0f2h,00fh,041h	;9191    OO=ASC(J$)-65
	defb 000h
l60710_fin:
l60711:	defw l60711_fin,60711		;919f   60711
	defb 08bh,020h,04ah,024h,0eeh,0ffh,096h,028h,00fh,060h,029h,020h,0f6h,020h,04ah,024h,0f0h,022h,06dh,022h,020h,0dah	;91a3   IF J$>CHR$(96) AND J$<"m" THEN
	defb 020h,08bh,020h,041h,028h,0ffh,095h,028h,04ah,024h,029h,0f2h,00fh,061h,02ch,015h,029h,0eeh,011h,020h,0dah	;91b9    IF A(ASC(J$)-97,4)>0 THEN
	defb 020h,04fh,04fh,0efh,0ffh,095h,028h,04ah,024h,029h,0f2h,00fh,061h	;91ce    OO=ASC(J$)-97
	defb 000h
l60711_fin:
l60712:	defw l60712_fin,60712		;91dc   60712
	defb 0c2h,020h,028h,01ch,02ch,001h,02ch,04fh,04fh,0f3h,019h,0f1h,00fh,060h,029h,02ch,011h,03ah	;91e0   PSET (300,OO*8+96),0:
	defb 0bdh,020h,018h,03ah	;91f2   COLOR 7:
	defb 091h,020h,023h,012h,02ch,0ffh,096h,028h,04fh,04fh,0f1h,00fh,041h,029h	;91f6   PRINT #1,CHR$(OO+65)
	defb 000h
l60712_fin:
l60713:	defw l60713_fin,60713		;9205   60713
	defb 04fh,058h,0efh,041h,028h,04fh,04fh,02ch,016h,029h,03ah	;9209   OX=A(OO,5):
	defb 04fh,059h,0efh,041h,028h,04fh,04fh,02ch,017h,029h	;9214   OY=A(OO,6)
	defb 000h
l60713_fin:
l60714:	defw l60714_fin,60714		;921f   60714
	defb 04fh,043h,0efh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,04fh,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,04fh,058h,0f2h,012h	;9223   OC=VPEEK(&HF000+(OY-1)*36+OX-1):
	defb 029h,03ah	;923b
	defb 08bh,020h,04fh,043h,0efh,012h,020h,0dah	;923d   IF OC=1 THEN
	defb 020h,04fh,043h,0efh,011h	;9245    OC=0
	defb 000h
l60714_fin:
l60715:	defw l60715_fin,60715		;924b   60715
	defb 04fh,058h,0efh,028h,028h,04fh,058h,0f2h,012h,029h,020h,0fch,020h,014h,029h,0f3h,00fh,00ah,0f1h,028h,028h,04fh,058h,0f2h	;924f   OX=((OX-1) \ 3)*10+((OX-1) MOD 3)*3+328
	defb 012h,029h,020h,0fbh,020h,014h,029h,0f3h,014h,0f1h,01ch,048h,001h	;9267
	defb 000h
l60715_fin:
l60716:	defw l60716_fin,60716		;9275   60716
	defb 04fh,059h,0efh,028h,028h,04fh,059h,0f2h,012h,029h,020h,0fch,020h,014h,029h,0f3h,018h,0f1h,028h,028h,04fh,059h,0f2h,012h	;9279   OY=((OY-1) \ 3)*7+((OY-1) MOD 3)*2
	defb 029h,020h,0fbh,020h,014h,029h,0f3h,013h	;9291
	defb 000h
l60716_fin:
l60717:	defw l60717_fin,60717		;929a   60717
	defb 0afh,020h,028h,04fh,058h,02ch,04fh,059h,029h,0f2h,028h,04fh,058h,0f1h,013h,02ch,04fh,059h,0f1h,012h,029h,02ch,043h,043h	;929e   LINE (OX,OY)-(OX+2,OY+1),CC(OC),BF
	defb 028h,04fh,043h,029h,02ch,042h,046h	;92b6
	defb 000h
l60717_fin:
l60718:	defw l60718_fin,60718		;92be   60718
	defb 082h,020h,04fh,049h,0efh,011h,020h,0d9h,020h,00fh,00fh,03ah	;92c2   FOR OI=0 TO 15:
	defb 083h	;92ce   NEXT
	defb 000h
l60718_fin:
l60719:	defw l60719_fin,60719		;92d0   60719
	defb 0c2h,020h,028h,01ch,02ch,001h,02ch,04fh,04fh,0f3h,019h,0f1h,00fh,060h,029h,02ch,011h,03ah	;92d4   PSET (300,OO*8+96),0:
	defb 0bdh,00fh,00fh,03ah	;92e6   COLOR15:
	defb 091h,020h,023h,012h,02ch,0ffh,096h,028h,04fh,04fh,0f1h,00fh,041h,029h	;92ea   PRINT #1,CHR$(OO+65)
	defb 000h
l60719_fin:
l60720:	defw l60720_fin,60720		;92f9   60720
	defb 0afh,020h,028h,04fh,058h,02ch,04fh,059h,029h,0f2h,028h,04fh,058h,0f1h,013h,02ch,04fh,059h,0f1h,012h,029h,02ch,00fh,00fh	;92fd   LINE (OX,OY)-(OX+2,OY+1),15,BF
	defb 02ch,042h,046h	;9315
	defb 000h
l60720_fin:
l60721:	defw l60721_fin,60721		;9319   60721
	defb 089h,020h,00eh,024h,0edh	;931d   GOTO 60708
	defb 000h
l60721_fin:
l60722:	defw l60722_fin,60722		;9323   60722
	defb 0afh,028h,00fh,0d6h,02ch,00fh,01eh,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,029h,029h,02ch,012h,02ch,042h,046h,03ah	;9327   LINE(214,30)-(310,41),1,BF:
	defb 08bh,020h,046h,046h,0efh,011h,020h,0dah	;933e   IF FF=0 THEN
	defb 020h,00eh,037h,0edh	;9346    60727
	defb 000h
l60722_fin:
l60723:	defw l60723_fin,60723		;934b   60723
	defb 082h,020h,04ch,04fh,0efh,011h,020h,0d9h,020h,046h,04dh,03ah	;934f   FOR LO=0 TO FM:
	defb 08bh,020h,042h,028h,04ch,04fh,02ch,015h,029h,0f0h,012h,020h,0f7h,020h,042h,028h,04ch,04fh,02ch,01ah,029h,0efh,012h,020h	;935b   IF B(LO,4)<1 OR B(LO,9)=1 THEN
	defb 0dah	;9373
	defb 020h,00eh,036h,0edh	;9374    60726
	defb 000h
l60723_fin:
l60724:	defw l60724_fin,60724		;9379   60724
	defb 04ch,058h,0efh,042h,028h,04ch,04fh,02ch,016h,029h,03ah	;937d   LX=B(LO,5):
	defb 04ch,059h,0efh,042h,028h,04ch,04fh,02ch,017h,029h	;9388   LY=B(LO,6)
	defb 000h
l60724_fin:
l60725:	defw l60725_fin,60725		;9393   60725
	defb 08dh,020h,00eh,038h,0edh	;9397   GOSUB 60728
	defb 000h
l60725_fin:
l60726:	defw l60726_fin,60726		;939d   60726
	defb 083h	;93a1   NEXT
	defb 000h
l60726_fin:
l60727:	defw l60727_fin,60727		;93a3   60727
	defb 08dh,020h,00eh,03dh,0edh,03ah	;93a7   GOSUB 60733:
	defb 08eh	;93ad   RETURN
	defb 000h
l60727_fin:

; Un punto (tres por dos) del plano, del color del terreno o del que diga LC
l60728:	defw l60728_fin,60728		;93af   60728
	defb 04ch,043h,0efh,042h,043h,028h,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,04ch,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,04ch	;93b3   LC=BC(VPEEK(&HF000+(LY-1)*36+LX-1))
	defb 058h,0f2h,012h,029h,029h	;93cb
	defb 000h
l60728_fin:
l60729:	defw l60729_fin,60729		;93d1   60729
	defb 04ch,058h,0efh,028h,028h,04ch,058h,0f2h,012h,029h,020h,0fch,020h,014h,029h,0f3h,00fh,00ah,0f1h,028h,028h,04ch,058h,0f2h	;93d5   LX=((LX-1) \ 3)*10+((LX-1) MOD 3)*3+329
	defb 012h,029h,020h,0fbh,020h,014h,029h,0f3h,014h,0f1h,01ch,049h,001h	;93ed
	defb 000h
l60729_fin:
l60730:	defw l60730_fin,60730		;93fb   60730
	defb 04ch,059h,0efh,028h,028h,04ch,059h,0f2h,012h,029h,020h,0fch,020h,014h,029h,0f3h,018h,0f1h,028h,028h,04ch,059h,0f2h,012h	;93ff   LY=((LY-1) \ 3)*7+((LY-1) MOD 3)*2+1
	defb 029h,020h,0fbh,020h,014h,029h,0f3h,013h,0f1h,012h	;9417
	defb 000h
l60730_fin:
l60731:	defw l60731_fin,60731		;9422   60731
	defb 0afh,020h,028h,04ch,058h,02ch,04ch,059h,029h,0f2h,028h,04ch,058h,0f1h,013h,02ch,04ch,059h,0f1h,012h,029h,02ch,043h,043h	;9426   LINE (LX,LY)-(LX+2,LY+1),CC(LC),BF
	defb 028h,04ch,043h,029h,02ch,042h,046h	;943e
	defb 000h
l60731_fin:
l60732:	defw l60732_fin,60732		;9446   60732
	defb 08eh	;944a   RETURN
	defb 000h
l60732_fin:

; El turno, los puntos y las casillas de la lista: repetidos de MAIN, y aqui sin usar
l60733:	defw l60733_fin,60733		;944c   60733
	defb 0afh,020h,028h,00fh,0d6h,02ch,00fh,01eh,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,029h,029h,02ch,015h,02ch,042h,046h	;9450   LINE (214,30)-(310,41),4,BF
	defb 000h
l60733_fin:
l60734:	defw l60734_fin,60734		;9468   60734
	defb 0c2h,020h,028h,00fh,0dah,02ch,00fh,020h,029h,02ch,011h,03ah	;946c   PSET (218,32),0:
	defb 091h,020h,023h,012h,02ch,0e4h,020h,022h,020h,054h,075h,072h,06eh,020h,023h,023h,023h,022h,03bh,054h,055h	;9478   PRINT #1,USING " Turn ###";TU
	defb 000h
l60734_fin:
;     Turno ###
l60735:	defw l60735_fin,60735		;948e   60735
	defb 08eh	;9492   RETURN
	defb 000h
l60735_fin:
l60736:	defw l60736_fin,60736		;9494   60736   (no se llega nunca)
	defb 0afh,020h,028h,00fh,0d6h,02ch,00fh,046h,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,051h,029h,02ch,015h,02ch,042h,046h	;9498   LINE (214,70)-(310,81),4,BF
	defb 000h
l60736_fin:
l60737:	defw l60737_fin,60737		;94b0   60737   (no se llega nunca)
	defb 0c2h,020h,028h,00fh,0dah,02ch,00fh,048h,029h,02ch,011h,03ah	;94b4   PSET (218,72),0:
	defb 091h,020h,023h,012h,02ch,0e4h,020h,022h,050h,06fh,069h,06eh,074h,020h,023h,023h,023h,020h,022h,03bh,04dh,050h	;94c0   PRINT #1,USING "Point ### ";MP
	defb 000h
l60737_fin:
;     Puntos ###
l60738:	defw l60738_fin,60738		;94d7   60738   (no se llega nunca)
	defb 08eh	;94db   RETURN
	defb 000h
l60738_fin:
l60739:	defw l60739_fin,60739		;94dd   60739   (no se llega nunca)
	defb 03ah,08fh,0e6h	;94e1   '
	defb 000h
l60739_fin:
l60740:	defw l60740_fin,60740		;94e5   60740   (no se llega nunca)
	defb 0c2h,020h,028h,01ch,038h,001h,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h,02ch,011h,03ah	;94e9   PSET (312,DU*8+96),0:
	defb 091h,020h,023h,012h,02ch,0e4h,020h,022h,026h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,028h,044h,055h	;94fb   PRINT #1,USING "&       &";A$(DU)
	defb 029h	;9513
	defb 000h
l60740_fin:
l60741:	defw l60741_fin,60741		;9515   60741   (no se llega nunca)
	defb 08eh	;9519   RETURN
	defb 000h
l60741_fin:
l60742:	defw l60742_fin,60742		;951b   60742   (no se llega nunca)
	defb 0c2h,020h,028h,01ch,0d9h,001h,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h,02ch,011h	;951f   PSET (473,DU*8+96),0
	defb 000h
l60742_fin:
l60743:	defw l60743_fin,60743		;9531   60743   (no se llega nunca)
	defb 091h,020h,023h,012h,02ch,0e4h,020h,022h,03ah,023h,023h,022h,03bh,041h,028h,044h,055h,02ch,012h,029h,03ah	;9535   PRINT #1,USING ":##";A(DU,1):
	defb 08eh	;954a   RETURN
	defb 000h
l60743_fin:
l60744:	defw l60744_fin,60744		;954c   60744   (no se llega nunca)
	defb 0c2h,020h,028h,01ch,07eh,001h,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h,02ch,011h,03ah	;9550   PSET (382,DU*8+96),0:
	defb 091h,020h,023h,012h,02ch,0e4h,020h,022h,058h,03dh,023h,023h,03ah,059h,03dh,023h,023h,022h,03bh,041h,028h,044h,055h,02ch	;9562   PRINT #1,USING "X=##:Y=##";A(DU,5),A(DU,6):
	defb 016h,029h,02ch,041h,028h,044h,055h,02ch,017h,029h,03ah	;957a
	defb 08eh	;9585   RETURN
	defb 000h
l60744_fin:

; Mueve la ventana sin salirse del mapa
l60745:	defw l60745_fin,60745		;9587   60745
	defb 08bh,020h,048h,058h,0f0h,012h,020h,0dah	;958b   IF HX<1 THEN
	defb 020h,048h,058h,0efh,012h	;9593    HX=1
	defb 000h
l60745_fin:
l60746:	defw l60746_fin,60746		;9599   60746
	defb 08bh,020h,048h,059h,0f0h,012h,020h,0dah	;959d   IF HY<1 THEN
	defb 020h,048h,059h,0efh,012h	;95a5    HY=1
	defb 000h
l60746_fin:
l60747:	defw l60747_fin,60747		;95ab   60747
	defb 08bh,020h,048h,058h,0eeh,00fh,00ah,020h,0dah	;95af   IF HX>10 THEN
	defb 020h,048h,058h,0efh,00fh,00ah	;95b8    HX=10
	defb 000h
l60747_fin:
l60748:	defw l60748_fin,60748		;95bf   60748
	defb 08bh,020h,048h,059h,0eeh,00fh,00ah,020h,0dah	;95c3   IF HY>10 THEN
	defb 020h,048h,059h,0efh,00fh,00ah	;95cc    HY=10
	defb 000h
l60748_fin:
l60749:	defw l60749_fin,60749		;95d3   60749
	defb 04bh,058h,0efh,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f1h,012h,03ah	;95d7   KX=(HX-1)*3+1:
	defb 04bh,059h,0efh,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f1h,012h	;95e5   KY=(HY-1)*3+1
	defb 000h
l60749_fin:
l60750:	defw l60750_fin,60750		;95f3   60750
	defb 08dh,020h,00eh,00ah,0edh	;95f7   GOSUB 60682
	defb 000h
l60750_fin:
l60751:	defw l60751_fin,60751		;95fd   60751
	defb 049h,058h,0efh,048h,058h,03ah	;9601   IX=HX:
	defb 049h,059h,0efh,048h,059h	;9607   IY=HY
	defb 000h
l60751_fin:
l60752:	defw l60752_fin,60752		;960d   60752
	defb 08eh	;9611   RETURN
	defb 000h
l60752_fin:

; La letra de un peloton propio, en el plano y en la ventana
l60753:	defw l60753_fin,60753		;9613   60753
	defb 047h,024h,0efh,0ffh,096h,028h,00fh,041h,0f1h,047h,047h,029h	;9617   G$=CHR$(65+GG)
	defb 000h
l60753_fin:
l60754:	defw l60754_fin,60754		;9624   60754
	defb 04ch,058h,0efh,041h,028h,047h,047h,02ch,016h,029h,03ah	;9628   LX=A(GG,5):
	defb 04ch,059h,0efh,041h,028h,047h,047h,02ch,017h,029h,03ah	;9633   LY=A(GG,6):
	defb 04ch,043h,0efh,018h,03ah	;963e   LC=7:
	defb 08dh,020h,00eh,039h,0edh	;9643   GOSUB 60729
	defb 000h
l60754_fin:
l60755:	defw l60755_fin,60755		;9649   60755
	defb 08bh,020h,041h,028h,047h,047h,02ch,016h,029h,0f0h,04bh,058h,020h,0f7h,020h,041h,028h,047h,047h,02ch,016h,029h,0eeh,04bh	;964d   IF A(GG,5)<KX OR A(GG,5)>KX+8 OR A(GG,6)<KY OR A(GG,6)>KY+8 THEN
	defb 058h,0f1h,019h,020h,0f7h,020h,041h,028h,047h,047h,02ch,017h,029h,0f0h,04bh,059h,020h,0f7h,020h,041h,028h,047h,047h,02ch	;9665
	defb 017h,029h,0eeh,04bh,059h,0f1h,019h,020h,0dah	;967d
	defb 020h,00eh,055h,0edh	;9686    60757
	defb 000h
l60755_fin:
l60756:	defw l60756_fin,60756		;968b   60756
	defb 0c2h,020h,028h,028h,041h,028h,047h,047h,02ch,016h,029h,0f2h,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f2h,012h,029h,0f3h	;968f   PSET ((A(GG,5)-(HX-1)*3-1)*16+56,(A(GG,6)-(HY-1)*3-1)*12+31),0:
	defb 00fh,010h,0f1h,00fh,038h,02ch,028h,041h,028h,047h,047h,02ch,017h,029h,0f2h,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f2h	;96a7
	defb 012h,029h,0f3h,00fh,00ch,0f1h,00fh,01fh,029h,02ch,011h,03ah	;96bf
	defb 091h,020h,023h,012h,02ch,047h,024h	;96cb   PRINT #1,G$
	defb 000h
l60756_fin:
l60757:	defw l60757_fin,60757		;96d3   60757
	defb 08eh	;96d7   RETURN
	defb 000h
l60757_fin:
l60758:	defw l60758_fin,60758		;96d9   60758   (no se llega nunca)
	defb 08eh	;96dd   RETURN
	defb 000h
l60758_fin:

; Escribe DATA: las tablas y los ajustes, un numero por renglon. Es la unica forma de pasarselo a MAIN; no es una partida guardada que se pueda recuperar
l61000:	defw l61000_fin,61000		;96df   61000
	defb 095h,020h,0a6h,020h,089h,020h,00eh,094h,0f2h	;96e3   ON ERROR GOTO 62100
	defb 000h
l61000_fin:
l61250:	defw l61250_fin,61250		;96ed   61250
	defb 0b0h,020h,022h,064h,061h,074h,061h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,013h	;96f1   OPEN "data" FOR OUTPUT AS #2
	defb 000h
l61250_fin:
l61260:	defw l61260_fin,61260		;9705   61260
	defb 08dh,020h,00eh,074h,0efh	;9709   GOSUB 61300
	defb 000h
l61260_fin:
l61270:	defw l61270_fin,61270		;970f   61270
	defb 0b4h,020h,023h,013h,03ah	;9713   CLOSE #2:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9718   ON ERROR GOTO 0:
	defb 08eh	;9722   RETURN
	defb 000h
l61270_fin:
l61300:	defw l61300_fin,61300		;9724   61300
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;9728   FOR I=0 TO 11:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,01ah,03ah	;9733   FOR J=0 TO 9:
	defb 091h,020h,023h,013h,02ch,041h,028h,049h,02ch,04ah,029h,03ah	;973d   PRINT #2,A(I,J):
	defb 083h,03ah	;9749   NEXT:
	defb 091h,020h,023h,013h,02ch,044h,028h,049h,029h,03ah	;974b   PRINT #2,D(I):
	defb 091h,020h,023h,013h,02ch,041h,024h,028h,049h,029h,03ah	;9755   PRINT #2,A$(I):
	defb 083h	;9760   NEXT
	defb 000h
l61300_fin:
l61310:	defw l61310_fin,61310		;9762   61310
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,018h,03ah	;9766   FOR I=0 TO 24:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,01ah,03ah	;9771   FOR J=0 TO 9:
	defb 091h,020h,023h,013h,02ch,042h,028h,049h,02ch,04ah,029h,03ah	;977b   PRINT #2,B(I,J):
	defb 083h,03ah	;9787   NEXT:
	defb 091h,020h,023h,013h,02ch,045h,028h,049h,029h,03ah	;9789   PRINT #2,E(I):
	defb 091h,020h,023h,013h,02ch,042h,024h,028h,049h,029h,03ah	;9793   PRINT #2,B$(I):
	defb 083h	;979e   NEXT
	defb 000h
l61310_fin:
l61320:	defw l61320_fin,61320		;97a0   61320
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ch,03ah	;97a4   FOR I=0 TO 12:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;97af   FOR J=0 TO 1:
	defb 091h,020h,023h,013h,02ch,046h,028h,049h,02ch,04ah,029h,03ah	;97b9   PRINT #2,F(I,J):
	defb 083h,03ah	;97c5   NEXT:
	defb 083h	;97c7   NEXT
	defb 000h
l61320_fin:
l61330:	defw l61330_fin,61330		;97c9   61330
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,015h,03ah	;97cd   FOR I=0 TO 4:
	defb 091h,020h,023h,013h,02ch,043h,024h,028h,049h,029h,03ah	;97d7   PRINT #2,C$(I):
	defb 083h	;97e2   NEXT
	defb 000h
l61330_fin:
l61340:	defw l61340_fin,61340		;97e4   61340
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h,03ah	;97e8   FOR I=0 TO 5:
	defb 091h,020h,023h,013h,02ch,042h,043h,028h,049h,029h,03ah	;97f2   PRINT #2,BC(I):
	defb 083h	;97fd   NEXT
	defb 000h
l61340_fin:
l61350:	defw l61350_fin,61350		;97ff   61350
	defb 091h,020h,023h,013h,02ch,04ch,044h,03ah	;9803   PRINT #2,LD:
	defb 091h,020h,023h,013h,02ch,046h,046h,03ah	;980b   PRINT #2,FF:
	defb 091h,020h,023h,013h,02ch,05ah,05ah,03ah	;9813   PRINT #2,ZZ:
	defb 091h,020h,023h,013h,02ch,046h,04ch,03ah	;981b   PRINT #2,FL:
	defb 091h,020h,023h,013h,02ch,046h,04dh	;9823   PRINT #2,FM
	defb 000h
l61350_fin:
l61360:	defw l61360_fin,61360		;982b   61360
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h,03ah	;982f   FOR I=0 TO 7:
	defb 091h,020h,023h,013h,02ch,043h,043h,028h,049h,029h,03ah	;9839   PRINT #2,CC(I):
	defb 083h	;9844   NEXT
	defb 000h
l61360_fin:
l61370:	defw l61370_fin,61370		;9846   61370
	defb 091h,020h,023h,013h,02ch,048h,059h,03ah	;984a   PRINT #2,HY:
	defb 091h,020h,023h,013h,02ch,048h,058h	;9852   PRINT #2,HX
	defb 000h
l61370_fin:
l61490:	defw l61490_fin,61490		;985a   61490
	defb 08eh	;985e   RETURN
	defb 000h
l61490_fin:

; Nadie llega aqui
l61800:	defw l61800_fin,61800		;9860   61800   (no se llega nunca)
	defb 090h	;9864   STOP
	defb 000h
l61800_fin:

; CTRL+STOP: nada. Un error: al titulo
l62000:	defw l62000_fin,62000		;9866   62000
	defb 08eh	;986a   RETURN
	defb 000h
l62000_fin:
l62100:	defw l62100_fin,62100		;986c   62100
	defb 08ah,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h,022h	;9870   RUN "autoexec.bas"
	defb 000h
l62100_fin:

; No hay mas lineas
	defw 00000h		;9881
