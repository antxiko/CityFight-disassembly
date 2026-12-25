; City Fight (Pony, 1986) para MSX2: la partida, 623 lineas
; Es el fichero MAIN. El mismo programa, solo en texto: src/main.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A$()  los nombres de los pelotones propios
;   A()   los doce pelotones propios, con diez datos cada uno
;   A0    el terreno que cruza la linea de tiro
;   A1    la linea de tiro: columna de salida
;   A2    la linea de tiro: fila de salida
;   A3    la linea de tiro: columna del blanco
;   A4    la linea de tiro: fila del blanco
;   A5    a que distancia va
;   A6    la casilla que cruza: columna
;   A7    la casilla que cruza: fila
;   A8    la casilla anterior: columna
;   A9    la casilla anterior: fila
;   AC    el numero de color bajo el punto que parpadea
;   AX    el punto que parpadea al dar ordenes: X
;   AY    el punto que parpadea al dar ordenes: Y
;   B$()  los nombres de los pelotones enemigos
;   B()   los pelotones enemigos, con diez datos cada uno
;   BB    pelotones propios retirados; se cuenta y no se usa
;   BC()  de terreno a numero de color
;   BN    hombres propios retirados
;   BP    los tiros propios del combate
;   C$()  los nombres de las ordenes
;   CC()  de numero de color a color
;   D()   1 si el peloton propio entra en el ataque
;   D1    espera
;   D9    espera
;   DT    los enemigos que hay en la lucha
;   DU    para gastar numeros al azar, para lo que devuelve USR y, en MAIN, que renglon de la lista se pinta
;   DV    las bajas propias
;   DW    los aciertos
;   E()   1 si el peloton enemigo cuenta en lo que se esta haciendo
;   EB    pelotones enemigos retirados; se cuenta y no se usa
;   EE    1 si en la casilla habia enemigos
;   EF    1 para pintar los puntos blancos y nada mas; en MAIN nadie lo pone
;   EN    hombres enemigos retirados
;   EP    los tiros del enemigo
;   F     cuantos pueden sumarse al fuego
;   F$    las dos cifras que se van tecleando
;   F()   las trece minas: columna y fila
;   F1    cuantos pelotones pueden hacer algo aun
;   F2    cuantos enemigos ha encontrado la busqueda
;   FF    1 con trampas, 0 en combate real
;   FL    el nivel del enemigo, de 1 a 9
;   FM    el numero del ultimo peloton enemigo
;   FX    el recuadro donde se busca, o la casilla a la que se tira: columna
;   FY    lo mismo: fila
;   FZ    el ultimo enemigo encontrado al buscar; -1, ninguno
;   G$    la letra del peloton que se pinta
;   G1    las bajas que se apuntan
;   GF    1 para esperar la tecla sin el parpadeo
;   GG    un peloton o el terreno de una casilla
;   HX    la ventana: su columna en recuadros, de 1 a 10
;   HY    la ventana: su fila en recuadros
;   I     cuentas; casi siempre, el peloton
;   I$    la tecla
;   I0    cuentas, en las minas
;   I1    1 si se ha pisado una mina
;   I4    el peloton que se borra; y cuentas
;   I5    cuentas; y los pelotones enemigos deshechos
;   I6    el enemigo al que se le da
;   I7    cuentas
;   IX    donde estaba la ventana: columna
;   IY    donde estaba la ventana: fila
;   J     cuentas; y si se ha encontrado algo
;   J$    la tecla, en la ayuda
;   J1    cuentas; en las ordenes del enemigo, a cuantos ve
;   J2    cuantos pelotones propios quedan
;   K     cuentas; en las ordenes del enemigo, el companiero mas cercano
;   KX    la primera columna que se ve en la ventana
;   KY    la primera fila que se ve en la ventana
;   L     una distancia, o los tiros de un peloton
;   LA    donde se escribe el numero que se teclea: X
;   LB    lo mismo: Y
;   LC    el numero de color del punto que se pinta
;   LD    la linea de tiro: 0 no cuenta, 1 a medias, 2 del todo
;   LM$   el mensaje del disparo
;   LO    cuentas, en la ayuda
;   LR    lo que corta la linea de tiro: 2 bosque, 5 edificio, 0 nada
;   LX    el punto del plano: X
;   LY    el punto del plano: Y
;   M     el peloton que actua; en las ordenes del enemigo, una distancia
;   MF    como ha acabado: 1 cuartel tomado, 2 el comandante se ha ido, 0 lo demas
;   MP    tus puntos de este turno
;   MT    se pone a 0 al tomar el cuartel y no la mira nadie: querria ser MP
;   MX    el cuartel enemigo: columna
;   MY    el cuartel enemigo: fila
;   N     lo que se hace: 1 buscar, 2 moverse, 3 disparar
;   NX    el recuadro del que busca: columna
;   NY    el recuadro del que busca: fila
;   OC    el terreno que hay bajo el punto que parpadea
;   OI    cuentas, en la ayuda
;   OO    el peloton que parpadea en la ayuda
;   OX    el punto que parpadea: X
;   OY    el punto que parpadea: Y
;   P     0xDD50, donde se le dejan los datos a END
;   PX    el cursor amarillo de antes; y donde se escribe
;   PY    lo mismo: Y
;   RO    cuantas veces puede disparar
;   RR    cuantas veces dispara
;   SS    a por quien va el peloton enemigo
;   SX    el paso: columnas; o el recuadro donde busca el enemigo
;   SY    el paso: filas; o el recuadro
;   TP    los puntos del enemigo este turno
;   TU    el turno
;   XX    la casilla de la que se sale: columna
;   YY    la casilla de la que se sale: fila
;   Z1    el angulo de la linea de tiro
;   ZZ    lo probable que es que te vean al atacar en grupo: 0,6 u 0,85

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Las tablas, como en INI. Cualquier error devuelve al titulo; CTRL+STOP no hace nada
l5:	defw l5_fin,5		;8001   5
	defb 092h,020h,01ch,058h,002h,02ch,00ch,02eh,0ddh,03ah	;8005   CLEAR 600,&HDD2E:
	defb 0ach,041h,0f2h,054h,03ah	;800f   DEFINTA-T:
	defb 095h,020h,090h,020h,08dh,020h,00eh,0ach,0eeh,03ah	;8014   ON STOP GOSUB 61100:
	defb 090h,020h,095h	;801e   STOP ON
	defb 000h
l5_fin:
l6:	defw l6_fin,6		;8022   6
	defb 0b0h,022h,047h,052h,050h,03ah,022h,082h,09ch,0b3h,041h,053h,023h,012h	;8026   OPEN"GRP:"FOROUTPUTAS#1
	defb 000h
l6_fin:
l10:	defw l10_fin,10		;8035   10
	defb 086h,041h,028h,00fh,00bh,02ch,01ah,029h,02ch,042h,028h,00fh,018h,02ch,01ah,029h,02ch,041h,024h,028h,00fh,00bh,029h,02ch	;8039   DIMA(11,9),B(24,9),A$(11),B$(24),C$(4),D(11),E(24),F(12,1),BC(5),CC(7)
	defb 042h,024h,028h,00fh,018h,029h,02ch,043h,024h,028h,015h,029h,02ch,044h,028h,00fh,00bh,029h,02ch,045h,028h,00fh,018h,029h	;8051
	defb 02ch,046h,028h,00fh,00ch,02ch,012h,029h,02ch,042h,043h,028h,016h,029h,02ch,043h,043h,028h,018h,029h	;8069
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;807e   20
	defb 095h,0a6h,089h,00eh,048h,0eeh	;8082   ONERRORGOTO61000
	defb 000h
l20_fin:

; Lee DATA y recoge la casilla del cuartel enemigo
l70:	defw l70_fin,70		;8089   70
	defb 0b0h,022h,064h,061h,074h,061h,022h,082h,085h,041h,053h,023h,013h	;808d   OPEN"data"FORINPUTAS#2
	defb 000h
l70_fin:
l100:	defw l100_fin,100		;809b   100
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;809f   FORI=0TO11:
	defb 082h,04ah,0efh,011h,0d9h,01ah,03ah	;80a7   FORJ=0TO9:
	defb 085h,023h,013h,02ch,041h,028h,049h,02ch,04ah,029h,03ah	;80ae   INPUT#2,A(I,J):
	defb 083h,03ah	;80b9   NEXT:
	defb 085h,023h,013h,02ch,044h,028h,049h,029h,03ah	;80bb   INPUT#2,D(I):
	defb 085h,023h,013h,02ch,041h,024h,028h,049h,029h,03ah	;80c4   INPUT#2,A$(I):
	defb 083h	;80ce   NEXT
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80d0   110
	defb 082h,049h,0efh,011h,0d9h,00fh,018h,03ah	;80d4   FORI=0TO24:
	defb 082h,04ah,0efh,011h,0d9h,01ah,03ah	;80dc   FORJ=0TO9:
	defb 085h,023h,013h,02ch,042h,028h,049h,02ch,04ah,029h,03ah	;80e3   INPUT#2,B(I,J):
	defb 083h,03ah	;80ee   NEXT:
	defb 085h,023h,013h,02ch,045h,028h,049h,029h,03ah	;80f0   INPUT#2,E(I):
	defb 085h,023h,013h,02ch,042h,024h,028h,049h,029h,03ah	;80f9   INPUT#2,B$(I):
	defb 083h	;8103   NEXT
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;8105   120
	defb 082h,049h,0efh,011h,0d9h,00fh,00ch,03ah	;8109   FORI=0TO12:
	defb 082h,04ah,0efh,011h,0d9h,012h,03ah	;8111   FORJ=0TO1:
	defb 085h,023h,013h,02ch,046h,028h,049h,02ch,04ah,029h,03ah	;8118   INPUT#2,F(I,J):
	defb 083h,03ah	;8123   NEXT:
	defb 083h	;8125   NEXT
	defb 000h
l120_fin:
l130:	defw l130_fin,130		;8127   130
	defb 082h,049h,0efh,011h,0d9h,015h,03ah	;812b   FORI=0TO4:
	defb 085h,023h,013h,02ch,043h,024h,028h,049h,029h,03ah	;8132   INPUT#2,C$(I):
	defb 083h	;813c   NEXT
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;813e   140
	defb 082h,049h,0efh,011h,0d9h,016h,03ah	;8142   FORI=0TO5:
	defb 085h,023h,013h,02ch,042h,043h,028h,049h,029h,03ah	;8149   INPUT#2,BC(I):
	defb 083h	;8153   NEXT
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8155   150
	defb 085h,023h,013h,02ch,04ch,044h,03ah	;8159   INPUT#2,LD:
	defb 085h,023h,013h,02ch,046h,046h,03ah	;8160   INPUT#2,FF:
	defb 085h,023h,013h,02ch,05ah,05ah,03ah	;8167   INPUT#2,ZZ:
	defb 085h,023h,013h,02ch,046h,04ch,03ah	;816e   INPUT#2,FL:
	defb 085h,023h,013h,02ch,046h,04dh	;8175   INPUT#2,FM
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;817c   160
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;8180   FORI=0TO7:
	defb 085h,023h,013h,02ch,043h,043h,028h,049h,029h,03ah	;8187   INPUT#2,CC(I):
	defb 083h	;8191   NEXT
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;8193   170
	defb 085h,023h,013h,02ch,048h,059h,03ah	;8197   INPUT#2,HY:
	defb 085h,023h,013h,02ch,048h,058h	;819e   INPUT#2,HX
	defb 000h
l170_fin:
l200:	defw l200_fin,200		;81a5   200
	defb 0b4h,023h,013h,03ah	;81a9   CLOSE#2:
	defb 049h,058h,0efh,048h,058h,03ah	;81ad   IX=HX:
	defb 049h,059h,0efh,048h,059h	;81b3   IY=HY
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;81b9   210
	defb 04dh,058h,0efh,0ffh,097h,028h,00ch,02eh,0ddh,029h,03ah	;81bd   MX=PEEK(&HDD2E):
	defb 04dh,059h,0efh,0ffh,097h,028h,00ch,02fh,0ddh,029h	;81c8   MY=PEEK(&HDD2F)
	defb 000h
l210_fin:

; Borra los mensajes y va a contar los puntos del primer turno
l300:	defw l300_fin,300		;81d3   300
	defb 08dh,020h,00eh,038h,0c7h,03ah	;81d7   GOSUB 51000:
	defb 089h,00eh,058h,01bh	;81dd   GOTO7000
	defb 000h
l300_fin:

; EMPIEZA EL TURNO: la lista de los pelotones
l1000:	defw l1000_fin,1000		;81e2   1000
	defb 08dh,00eh,020h,0cbh,03ah	;81e6   GOSUB52000:
	defb 08dh,00eh,0d8h,0d6h	;81eb   GOSUB55000
	defb 000h
l1000_fin:

; Uno a uno, los propios. Al que esta clavado no se le puede ordenar nada
l1010:	defw l1010_fin,1010		;81f0   1010
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh	;81f4   FORI=0TO11
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;81fc   1020
	defb 08bh,041h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;8200   IFA(I,4)<1THEN
	defb 00eh,0b0h,004h	;820a   1200
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;820e   1030
	defb 08bh,041h,028h,049h,02ch,013h,029h,0efh,011h,0dah	;8212   IFA(I,2)=0THEN
	defb 00eh,02eh,004h	;821c   1070
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8220   1040
	defb 08dh,00eh,038h,0c7h,03ah	;8224   GOSUB51000:
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;8229   PSET(16,140):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,022h,0cah,022h,03bh	;8232   PRINT#1,A$(I);"ハ";
	defb 000h
l1040_fin:
;     : (va detras del nombre del peloton)
l1050:	defw l1050_fin,1050		;8241   1050
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;8245   PSET(16,148):
	defb 091h,023h,012h,02ch,022h,0b8h,0b7h,0deh,0c2h,0deh,0b9h,0c3h,0deh,020h,0d2h,0b2h,0dah,0b2h,0c3h,0deh,0b7h,0cfh,0beh,0ddh	;824e   PRINT#1,"クキ゛ツ゛ケテ゛ メイレイテ゛キマセン!";
	defb 021h,022h,03bh	;8266
	defb 000h
l1050_fin:
;     esta clavado y no se le puede ordenar nada
l1060:	defw l1060_fin,1060		;826a   1060
	defb 0c0h,03ah	;826e   BEEP:
	defb 08dh,00eh,014h,0cdh,03ah	;8270   GOSUB52500:
	defb 08dh,00eh,038h,0c7h,03ah	;8275   GOSUB51000:
	defb 089h,00eh,0b0h,004h	;827a   GOTO1200
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;827f   1070
	defb 0c2h,028h,01ch,00ah,001h,02ch,049h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;8283   PSET(266,I*8+96):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,028h,049h,029h	;8291   PRINT#1,USING"&       &";A$(I)
	defb 000h
l1070_fin:

; La orden: 0 nada, 1 buscar, 2 vigilar y moverse, 3 avanzar, 4 disparar, 5 cuerpo a tierra. Con / sale la ayuda, y los cursores mueven la ventana
l1100:	defw l1100_fin,1100		;82a8   1100
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;82ac   PSET(16,140):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,03ah	;82b5   PRINT#1,A$(I);:
	defb 091h,023h,012h,02ch,022h,0c6h,020h,0c0h,0b2h,0bdh,0d9h,020h,0d2h,0b2h,0dah,0b2h,0cah,03fh,022h,03bh	;82c0   PRINT#1,"ニ タイスル メイレイハ?";
	defb 000h
l1100_fin:
;     : que orden le das?
l1110:	defw l1110_fin,1110		;82d5   1110
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;82d9   PSET(16,156):
	defb 091h,023h,012h,02ch,022h,05bh,030h,05dh,0c5h,0bch,02ch,05bh,031h,05dh,0bbh,0b8h,0c3h,0b7h,02ch,05bh,032h,05dh,0b9h,0b2h	;82e2   PRINT#1,"[0]ナシ,[1]サクテキ,[2]ケイカイイト゛ウ";
	defb 0b6h,0b2h,0b2h,0c4h,0deh,0b3h,022h,03bh	;82fa
	defb 000h
l1110_fin:
;     [0] Ninguna, [1] buscar, [2] moverse vigilando
l1120:	defw l1120_fin,1120		;8303   1120
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;8307   PSET(16,164):
	defb 091h,023h,012h,02ch,022h,05bh,033h,05dh,0b7h,0aeh,0b3h,0bah,0b3h,02ch,05bh,034h,05dh,0bch,0ach,0b9h,0deh,0b7h,02ch,05bh	;8310   PRINT#1,"[3]キョウコウ,[4]シャケ゛キ,[5]クキ゛ツ゛ケ";
	defb 035h,05dh,0b8h,0b7h,0deh,0c2h,0deh,0b9h,022h,03bh	;8328
	defb 000h
l1120_fin:
;     [3] Avance forzado, [4] disparar, [5] cuerpo a tierra
l1130:	defw l1130_fin,1130		;8333   1130
	defb 08dh,00eh,044h,0deh,03ah	;8337   GOSUB56900:
	defb 08dh,00eh,0c0h,0dah,03ah	;833c   GOSUB56000:
	defb 08bh,049h,024h,0f0h,022h,02fh,022h,0f7h,049h,024h,0eeh,022h,035h,022h,0dah	;8341   IFI$<"/"ORI$>"5"THEN
	defb 00eh,06ah,004h	;8350   1130
	defb 000h
l1130_fin:
l1135:	defw l1135_fin,1135		;8354   1135
	defb 08bh,049h,024h,0efh,022h,02fh,022h,020h,0dah	;8358   IFI$="/" THEN
	defb 08dh,00eh,090h,0e2h,03ah	;8361   GOSUB58000:
	defb 089h,00eh,06ah,004h	;8366   GOTO1130
	defb 000h
l1135_fin:
l1140:	defw l1140_fin,1140		;836b   1140
	defb 08bh,049h,024h,0efh,022h,035h,022h,020h,0dah	;836f   IFI$="5" THEN
	defb 041h,028h,049h,02ch,013h,029h,0efh,013h,03ah	;8378   A(I,2)=2:
	defb 041h,028h,049h,02ch,014h,029h,0efh,011h,03ah	;8381   A(I,3)=0:
	defb 089h,00eh,0b0h,004h	;838a   GOTO1200
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;838f   1150
	defb 041h,028h,049h,02ch,014h,029h,0efh,0ffh,094h,028h,049h,024h,029h	;8393   A(I,3)=VAL(I$)
	defb 000h
l1150_fin:
l1200:	defw l1200_fin,1200		;83a1   1200
	defb 044h,055h,0efh,049h,03ah	;83a5   DU=I:
	defb 08dh,00eh,0cch,0d8h,03ah	;83aa   GOSUB55500:
	defb 08dh,00eh,0e4h,0edh,03ah	;83af   GOSUB60900:
	defb 083h	;83b4   NEXT
	defb 000h
l1200_fin:

; Las ordenes del enemigo. Primero cuenta cuantos propios quedan (J2) y a cuantos ve (J1)
l1210:	defw l1210_fin,1210		;83b6   1210
	defb 08dh,00eh,038h,0c7h,03ah	;83ba   GOSUB51000:
	defb 08dh,00eh,020h,0cbh,03ah	;83bf   GOSUB52000:
	defb 08dh,00eh,0d8h,0d6h,03ah	;83c4   GOSUB55000:
	defb 08dh,00eh,0dch,0e6h	;83c9   GOSUB59100
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;83ce   1220
	defb 0c2h,028h,00fh,018h,02ch,00fh,09ch,029h,03ah	;83d2   PSET(24,156):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,0c9h,020h,0d2h,0b2h,0dah,0b2h,021h,022h,03bh,03ah	;83db   PRINT#1,"テキノ メイレイ!";:
	defb 0c0h	;83ec   BEEP
	defb 000h
l1220_fin:
;     Ordenes del enemigo!
l1300:	defw l1300_fin,1300		;83ee   1300
	defb 04ah,031h,0efh,011h,03ah	;83f2   J1=0:
	defb 04ah,032h,0efh,011h,03ah	;83f7   J2=0:
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;83fc   FORI=0TO11:
	defb 08bh,041h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;8404   IFA(I,4)<1THEN
	defb 00eh,016h,005h	;840e   1302
	defb 000h
l1300_fin:
l1301:	defw l1301_fin,1301		;8412   1301
	defb 04ah,032h,0efh,04ah,032h,0f1h,012h,03ah	;8416   J2=J2+1:
	defb 08bh,041h,028h,049h,02ch,01ah,029h,0efh,012h,0dah	;841e   IFA(I,9)=1THEN
	defb 04ah,031h,0efh,04ah,031h,0f1h,012h	;8428   J1=J1+1
	defb 000h
l1301_fin:
l1302:	defw l1302_fin,1302		;8430   1302
	defb 083h	;8434   NEXT
	defb 000h
l1302_fin:

; El que esta clavado o muerto, nada
l1304:	defw l1304_fin,1304		;8436   1304
	defb 082h,049h,0efh,011h,0d9h,046h,04dh,03ah	;843a   FORI=0TOFM:
	defb 08bh,042h,028h,049h,02ch,013h,029h,0f0h,0eeh,011h,0f7h,042h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;8442   IFB(I,2)<>0ORB(I,4)<1THEN
	defb 042h,028h,049h,02ch,014h,029h,0efh,011h,03ah	;8456   B(I,3)=0:
	defb 089h,00eh,0d2h,005h	;845f   GOTO1490
	defb 000h
l1304_fin:

; El comandante enemigo siempre dispara; y si ve a mas de la mitad, disparan todos
l1305:	defw l1305_fin,1305		;8464   1305
	defb 08bh,049h,0efh,011h,0f7h,04ah,031h,0eeh,04ah,032h,0f4h,013h,0dah	;8468   IFI=0ORJ1>J2/2THEN
	defb 042h,028h,049h,02ch,014h,029h,0efh,015h,03ah	;8475   B(I,3)=4:
	defb 089h,00eh,0d2h,005h	;847e   GOTO1490
	defb 000h
l1305_fin:

; Del peloton 6 en adelante, si los tuyos lo han visto, la mitad de las veces va a por uno de los doce propios, elegido al azar aunque este muerto
l1306:	defw l1306_fin,1306		;8483   1306
	defb 08bh,049h,0eeh,016h,0f6h,042h,028h,049h,02ch,01ah,029h,0efh,012h,0f6h,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h	;8487   IFI>5ANDB(I,9)=1ANDRND(1)>.5THEN
	defb 000h,0dah	;849f
	defb 042h,028h,049h,02ch,014h,029h,0efh,014h,03ah	;84a1   B(I,3)=3:
	defb 042h,028h,049h,02ch,011h,029h,0efh,0f2h,00fh,00ah,0f3h,028h,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ch,029h	;84aa   B(I,0)=-10*(INT(RND(1)*12)+1):
	defb 0f1h,012h,029h,03ah	;84c2
	defb 089h,00eh,0d2h,005h	;84c6   GOTO1490
	defb 000h
l1306_fin:

; Con tres hombres o mas (o con cuatro, a cara o cruz): dispara si lo han visto o si ha tenido a alguien en su casilla; si no, a cara o cruz entre disparar y buscar
l1310:	defw l1310_fin,1310		;84cb   1310
	defb 08bh,042h,028h,049h,02ch,015h,029h,0eeh,013h,0f1h,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h,0dah	;84cf   IFB(I,4)>2+INT(RND(1)*2)THEN
	defb 08bh,042h,028h,049h,02ch,018h,029h,0efh,012h,0f7h,042h,028h,049h,02ch,01ah,029h,0efh,012h,0f7h,0ffh,088h,028h,012h,029h	;84e5   IFB(I,7)=1ORB(I,9)=1ORRND(1)>.5THEN
	defb 0eeh,01dh,040h,050h,000h,000h,0dah	;84fd
	defb 042h,028h,049h,02ch,014h,029h,0efh,015h,03ah	;8504   B(I,3)=4:
	defb 089h,00eh,0d2h,005h	;850d   GOTO1490
	defb 03ah,0a1h,042h,028h,049h,02ch,014h,029h,0efh,012h,03ah	;8511   ELSEB(I,3)=1:
	defb 089h,00eh,0d2h,005h	;851c   GOTO1490
	defb 000h
l1310_fin:

; Con pocos hombres, busca al companiero de tres o mas que tenga mas cerca. La distancia en Y esta mal: suma las dos en vez de restarlas, asi que cuenta de mas y gana el que esta mas arriba
l1320:	defw l1320_fin,1320		;8521   1320
	defb 04ch,0efh,00fh,064h,03ah	;8525   L=100:
	defb 04bh,0efh,0f2h,012h,03ah	;852a   K=-1:
	defb 082h,04ah,0efh,011h,0d9h,046h,04dh	;852f   FORJ=0TOFM
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8537   1330
	defb 08bh,04ah,0efh,049h,020h,0f7h,042h,028h,04ah,02ch,015h,029h,0f0h,014h,0dah	;853b   IFJ=I ORB(J,4)<3THEN
	defb 00eh,06eh,005h	;854a   1390
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;854e   1340
	defb 04dh,0efh,0ffh,086h,028h,042h,028h,049h,02ch,016h,029h,0f2h,042h,028h,04ah,02ch,016h,029h,029h,0f1h,0ffh,086h,028h,042h	;8552   M=ABS(B(I,5)-B(J,5))+ABS(B(I,6)+B(J,6)):
	defb 028h,049h,02ch,017h,029h,0f1h,042h,028h,04ah,02ch,017h,029h,029h,03ah	;856a
	defb 08bh,04dh,0f0h,04ch,020h,0dah	;8578   IFM<L THEN
	defb 04ch,0efh,04dh,03ah	;857e   L=M:
	defb 04bh,0efh,04ah	;8582   K=J
	defb 000h
l1340_fin:
l1390:	defw l1390_fin,1390		;8586   1390
	defb 083h	;858a   NEXT
	defb 000h
l1390_fin:

; Si no queda ningun companiero asi, huye hacia arriba
l1400:	defw l1400_fin,1400		;858c   1400
	defb 08bh,04bh,0efh,0f2h,012h,0dah	;8590   IFK=-1THEN
	defb 042h,028h,049h,02ch,011h,029h,0efh,0f2h,012h,03ah	;8596   B(I,0)=-1:
	defb 042h,028h,049h,02ch,014h,029h,0efh,014h,03ah	;85a0   B(I,3)=3:
	defb 089h,00eh,0d2h,005h	;85a9   GOTO1490
	defb 000h
l1400_fin:

; Si le sale lejos, cuerpo a tierra; si no, va a juntarse con el. El destino lo apunta en la casilla de la carga completa
l1410:	defw l1410_fin,1410		;85ae   1410
	defb 08bh,04ch,0eeh,00fh,00ah,0f1h,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h,0dah	;85b2   IFL>10+INT(RND(1)*10)THEN
	defb 042h,028h,049h,02ch,014h,029h,0efh,011h,03ah	;85c5   B(I,3)=0:
	defb 042h,028h,049h,02ch,013h,029h,0efh,013h,03ah	;85ce   B(I,2)=2:
	defb 089h,00eh,0d2h,005h	;85d7   GOTO1490
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;85dc   1420
	defb 042h,028h,049h,02ch,014h,029h,0efh,014h,03ah	;85e0   B(I,3)=3:
	defb 042h,028h,049h,02ch,011h,029h,0efh,04bh	;85e9   B(I,0)=K
	defb 000h
l1420_fin:

; El siguiente
l1490:	defw l1490_fin,1490		;85f2   1490
	defb 083h	;85f6   NEXT
	defb 000h
l1490_fin:

; LAS ACCIONES: una tuya y una del enemigo, por turnos, hasta que a los dos se les acaban los puntos
l1900:	defw l1900_fin,1900		;85f8   1900
	defb 08dh,00eh,038h,0c7h	;85fc   GOSUB51000
	defb 000h
l1900_fin:
l2000:	defw l2000_fin,2000		;8601   2000
	defb 08bh,04dh,050h,0f0h,012h,0f6h,054h,050h,0f0h,012h,0dah	;8605   IFMP<1ANDTP<1THEN
	defb 00eh,0b8h,00bh	;8610   3000
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;8614   2010
	defb 08bh,04dh,050h,0f0h,012h,0dah	;8618   IFMP<1THEN
	defb 00eh,0c4h,009h	;861e   2500
	defb 000h
l2010_fin:
l2100:	defw l2100_fin,2100		;8622   2100
	defb 08dh,00eh,010h,027h	;8626   GOSUB10000
	defb 000h
l2100_fin:
l2500:	defw l2500_fin,2500		;862b   2500
	defb 08bh,054h,050h,0f0h,012h,0dah	;862f   IFTP<1THEN
	defb 00eh,0d0h,007h	;8635   2000
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;8639   2510
	defb 08dh,00eh,038h,0c7h	;863d   GOSUB51000
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;8642   2520
	defb 0c2h,028h,00fh,018h,02ch,00fh,09ch,029h,03ah	;8646   PSET(24,156):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,020h,0bbh,0b8h,0beh,0ddh,021h,022h,03bh	;864f   PRINT#1,"テキ サクセン!";
	defb 000h
l2520_fin:
;     Accion del enemigo!
l2600:	defw l2600_fin,2600		;865f   2600
	defb 08dh,00eh,098h,03ah	;8663   GOSUB15000
	defb 000h
l2600_fin:
l2650:	defw l2650_fin,2650		;8668   2650
	defb 08dh,00eh,038h,0c7h	;866c   GOSUB51000
	defb 000h
l2650_fin:

; Otra vez
l2990:	defw l2990_fin,2990		;8671   2990
	defb 089h,00eh,0d0h,007h	;8675   GOTO2000
	defb 000h
l2990_fin:

; FIN DEL TURNO. Los propios que comparten casilla con un enemigo: se avisa y se apunta en los dos
l3000:	defw l3000_fin,3000		;867a   3000
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;867e   FORI=0TO11:
	defb 04bh,0efh,011h	;8686   K=0
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;868a   3010
	defb 08bh,041h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;868e   IFA(I,4)<1THEN
	defb 00eh,0a2h,00dh	;8698   3490
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;869c   3020
	defb 082h,04ah,0efh,011h,0d9h,046h,04dh	;86a0   FORJ=0TOFM
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;86a8   3030
	defb 08bh,042h,028h,04ah,02ch,015h,029h,0f0h,012h,020h,0dah	;86ac   IFB(J,4)<1 THEN
	defb 00eh,03eh,00dh	;86b7   3390
	defb 000h
l3030_fin:
l3100:	defw l3100_fin,3100		;86bb   3100
	defb 08bh,041h,028h,049h,02ch,016h,029h,0f0h,0eeh,042h,028h,04ah,02ch,016h,029h,0dah	;86bf   IFA(I,5)<>B(J,5)THEN
	defb 00eh,03eh,00dh	;86cf   3390
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;86d3   3110
	defb 08bh,041h,028h,049h,02ch,017h,029h,0f0h,0eeh,042h,028h,04ah,02ch,017h,029h,0dah	;86d7   IFA(I,6)<>B(J,6)THEN
	defb 00eh,03eh,00dh	;86e7   3390
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;86eb   3120
	defb 08bh,04bh,0f0h,0eeh,011h,0dah	;86ef   IFK<>0THEN
	defb 00eh,04eh,00ch	;86f5   3150
	defb 03ah,0a1h,0c0h,03ah	;86f8   ELSEBEEP:
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;86fc   PSET(16,140):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,022h,0c4h,020h,0b5h,0c5h,0bch,0deh,0bdh,0b8h,0aah,0b1h,0c6h,022h,03bh	;8705   PRINT#1,A$(I);"ト オナシ゛スクェアニ";
	defb 000h
l3120_fin:
;     : en su misma casilla
l3130:	defw l3130_fin,3130		;871e   3130
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;8722   PSET(16,148):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,0cch,0deh,0c0h,0b2h,020h,0b1h,0d8h,021h,022h,03bh	;872b   PRINT#1,"テキフ゛タイ アリ!";
	defb 000h
l3130_fin:
;     hay un peloton enemigo!
l3140:	defw l3140_fin,3140		;873d   3140
	defb 08dh,00eh,014h,0cdh,03ah	;8741   GOSUB52500:
	defb 08dh,00eh,038h,0c7h	;8746   GOSUB51000
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;874b   3150
	defb 041h,028h,049h,02ch,018h,029h,0efh,012h,03ah	;874f   A(I,7)=1:
	defb 042h,028h,04ah,02ch,018h,029h,0efh,012h,03ah	;8758   B(J,7)=1:
	defb 04bh,0efh,012h	;8761   K=1
	defb 000h
l3150_fin:
l3390:	defw l3390_fin,3390		;8765   3390
	defb 083h	;8769   NEXT
	defb 000h
l3390_fin:
l3490:	defw l3490_fin,3490		;876b   3490
	defb 083h	;876f   NEXT
	defb 000h
l3490_fin:

; La municion se repone sola, pero solo al que la tiene justo a cero. Lo que haya por debajo de cero no se repone nunca
l4000:	defw l4000_fin,4000		;8771   4000
	defb 08dh,00eh,038h,0c7h	;8775   GOSUB51000
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;877a   4010
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh	;877e   FORI=0TO11
	defb 000h
l4010_fin:
l4015:	defw l4015_fin,4015		;8786   4015
	defb 08bh,041h,028h,049h,02ch,015h,029h,0f0h,012h,0f7h,041h,028h,049h,02ch,012h,029h,0f0h,0eeh,011h,0dah	;878a   IFA(I,4)<1ORA(I,1)<>0THEN
	defb 00eh,08ah,011h	;879e   4490
	defb 000h
l4015_fin:

; Siempre se cumple: aqui la municion es cero
l4020:	defw l4020_fin,4020		;87a2   4020
	defb 08bh,041h,028h,049h,02ch,012h,029h,0f0h,015h,0dah	;87a6   IFA(I,1)<4THEN
	defb 00eh,0c8h,00fh	;87b0   4040
	defb 000h
l4020_fin:

; Una de cada dos fallaria, pero no se llega nunca
l4030:	defw l4030_fin,4030		;87b4   4030
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,0dah	;87b8   IFRND(1)>.5THEN
	defb 00eh,0cch,010h	;87c5   4300
	defb 000h
l4030_fin:

; La municion se repone sola, pero solo al que la tiene justo a cero. Lo que haya por debajo de cero no se repone nunca
l4040:	defw l4040_fin,4040		;87c9   4040
	defb 041h,028h,049h,02ch,012h,029h,0efh,041h,028h,049h,02ch,011h,029h	;87cd   A(I,1)=A(I,0)
	defb 000h
l4040_fin:

; El aviso
l4050:	defw l4050_fin,4050		;87db   4050
	defb 0c0h,03ah	;87df   BEEP:
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;87e1   PSET(16,156):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,022h,0c0h,0deh,0ddh,0d4h,0b8h,0ceh,0b7h,0adh,0b3h,020h,0beh,0b2h,0bah	;87ea   PRINT#1,A$(I);"タ゛ンヤクホキュウ セイコウ!";
	defb 0b3h,021h,022h,03bh	;8802
	defb 000h
l4050_fin:
;     : municion repuesta!
l4060:	defw l4060_fin,4060		;8807   4060
	defb 0c2h,028h,01ch,0a2h,001h,02ch,049h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;880b   PSET(418,I*8+96):
	defb 091h,023h,012h,02ch,0e4h,022h,03ah,023h,023h,022h,03bh,041h,028h,049h,02ch,012h,029h	;8819   PRINT#1,USING":##";A(I,1)
	defb 000h
l4060_fin:
l4070:	defw l4070_fin,4070		;882b   4070
	defb 08dh,00eh,014h,0cdh	;882f   GOSUB52500
	defb 000h
l4070_fin:
l4080:	defw l4080_fin,4080		;8834   4080
	defb 0c0h,03ah	;8838   BEEP:
	defb 08dh,00eh,038h,0c7h	;883a   GOSUB51000
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;883f   4090
	defb 089h,00eh,08ah,011h	;8843   GOTO4490
	defb 000h
l4090_fin:

; "Fallo al reponer municion": el texto que no sale nunca
l4300:	defw l4300_fin,4300		;8848   4300
	defb 0c0h,03ah	;884c   BEEP:
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;884e   PSET(16,156):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,022h,0c0h,0deh,0ddh,0d4h,0b8h,0ceh,0b7h,0adh,0b3h,020h,0bch,0afh,0cah	;8857   PRINT#1,A$(I);"タ゛ンヤクホキュウ シッハ゜イ!";
	defb 0dfh,0b2h,021h,022h,03bh	;886f
	defb 000h
l4300_fin:
;     : no ha llegado la municion!
l4310:	defw l4310_fin,4310		;8875   4310
	defb 089h,00eh,0e6h,00fh	;8879   GOTO4070
	defb 000h
l4310_fin:

; El siguiente
l4490:	defw l4490_fin,4490		;887e   4490
	defb 083h	;8882   NEXT
	defb 000h
l4490_fin:

; Al enemigo, la mitad de las veces, y le pone lo que haya en la casilla 0, que las lineas 1306, 1400 y 1420 pueden haber cambiado
l4500:	defw l4500_fin,4500		;8884   4500
	defb 082h,049h,0efh,011h,0d9h,046h,04dh	;8888   FORI=0TOFM
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;8890   4510
	defb 08bh,042h,028h,049h,02ch,015h,029h,0f0h,012h,0f7h,042h,028h,049h,02ch,012h,029h,0f0h,0eeh,011h,0dah	;8894   IFB(I,4)<1ORB(I,1)<>0THEN
	defb 00eh,07eh,013h	;88a8   4990
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;88ac   4520
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,0dah	;88b0   IFRND(1)>.5THEN
	defb 042h,028h,049h,02ch,012h,029h,0efh,042h,028h,049h,02ch,011h,029h	;88bd   B(I,1)=B(I,0)
	defb 000h
l4520_fin:
l4990:	defw l4990_fin,4990		;88cb   4990
	defb 083h	;88cf   NEXT
	defb 000h
l4990_fin:

; A cada peloton clavado: se levanta? Hay 2.000 vueltas para contestar
l5000:	defw l5000_fin,5000		;88d1   5000
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh	;88d5   FORI=0TO11
	defb 000h
l5000_fin:
l5010:	defw l5010_fin,5010		;88dd   5010
	defb 08bh,041h,028h,049h,02ch,013h,029h,0efh,011h,0f7h,041h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;88e1   IFA(I,2)=0ORA(I,4)<1THEN
	defb 00eh,072h,015h	;88f4   5490
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;88f8   5020
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;88fc   PSET(16,140):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,022h,0c9h,020h,0b8h,0b7h,0deh,0c2h,0deh,0b9h,0bch,0deh,0aeh,0b3h,0c0h	;8905   PRINT#1,A$(I);"ノ クキ゛ツ゛ケシ゛ョウタイヲ";
	defb 0b2h,0a6h,022h,03bh	;891d
	defb 000h
l5020_fin:
;     sigue clavado:
l5030:	defw l5030_fin,5030		;8922   5030
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;8926   PSET(16,148):
	defb 091h,023h,012h,02ch,022h,05bh,059h,05dh,03dh,0b6h,0b2h,0bch,0deh,0aeh,020h,02ch,05bh,04eh,05dh,03dh,0bfh,0c9h,0cfh,0cfh	;892f   PRINT#1,"[Y]=カイシ゛ョ ,[N]=ソノママ";
	defb 022h,03bh	;8947
	defb 000h
l5030_fin:
;     [Y] que se levante, [N] que siga asi
l5040:	defw l5040_fin,5040		;894a   5040
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h	;894e   FOR J=1 TO 2000
	defb 000h
l5040_fin:
l5050:	defw l5050_fin,5050		;895a   5050
	defb 049h,024h,0efh,0ech,03ah	;895e   I$=INKEY$:
	defb 08bh,049h,024h,0efh,022h,06eh,022h,0f7h,049h,024h,0efh,022h,079h,022h,0f7h,049h,024h,0efh,022h,04eh,022h,0f7h,049h,024h	;8963   IFI$="n"ORI$="y"ORI$="N"ORI$="Y"THEN
	defb 0efh,022h,059h,022h,0dah	;897b
	defb 04ah,0efh,01ch,0d0h,007h	;8980   J=2000
	defb 000h
l5050_fin:
l5060:	defw l5060_fin,5060		;8986   5060
	defb 083h	;898a   NEXT
	defb 000h
l5060_fin:
l5070:	defw l5070_fin,5070		;898c   5070
	defb 08bh,049h,024h,0efh,022h,079h,022h,0f7h,049h,024h,0efh,022h,059h,022h,0dah	;8990   IFI$="y"ORI$="Y"THEN
	defb 00eh,0ech,013h	;899f   5100
	defb 000h
l5070_fin:
l5080:	defw l5080_fin,5080		;89a3   5080
	defb 089h,00eh,018h,015h	;89a7   GOTO5400
	defb 000h
l5080_fin:

; Si se tiro por orden, siempre; si fue por bajas, una de cada dos
l5100:	defw l5100_fin,5100		;89ac   5100
	defb 08bh,041h,028h,049h,02ch,013h,029h,0efh,013h,0f7h,028h,041h,028h,049h,02ch,013h,029h,0efh,012h,0f6h,0ffh,088h,028h,012h	;89b0   IFA(I,2)=2OR(A(I,2)=1ANDRND(1)>.5)THEN
	defb 029h,0eeh,01dh,040h,050h,000h,000h,029h,0dah	;89c8
	defb 00eh,0b4h,014h	;89d1   5300
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;89d5   5110
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;89d9   PSET(16,164):
	defb 091h,023h,012h,02ch,022h,0b6h,0b2h,0bch,0deh,0aeh,020h,0bch,0afh,0cah,0dfh,0b2h,021h,022h,03bh,03ah	;89e2   PRINT#1,"カイシ゛ョ シッハ゜イ!";:
	defb 089h,00eh,018h,015h	;89f6   GOTO5400
	defb 000h
l5110_fin:
;     No consigue levantarse!

; Se levanta
l5300:	defw l5300_fin,5300		;89fb   5300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;89ff   PSET(16,164):
	defb 091h,023h,012h,02ch,022h,0b6h,0b2h,0bch,0deh,0aeh,020h,0beh,0b2h,0bah,0b3h,020h,021h,022h,03bh	;8a08   PRINT#1,"カイシ゛ョ セイコウ !";
	defb 000h
l5300_fin:
;     Se levanta!
l5310:	defw l5310_fin,5310		;8a1c   5310
	defb 041h,028h,049h,02ch,013h,029h,0efh,011h,03ah	;8a20   A(I,2)=0:
	defb 041h,028h,049h,02ch,014h,029h,0efh,011h	;8a29   A(I,3)=0
	defb 000h
l5310_fin:
l5320:	defw l5320_fin,5320		;8a32   5320
	defb 0c2h,028h,01ch,0bah,001h,02ch,049h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;8a36   PSET(442,I*8+96):
	defb 091h,023h,012h,02ch,043h,024h,028h,011h,029h,03bh,022h,020h,022h,03bh	;8a44   PRINT#1,C$(0);" ";
	defb 000h
l5320_fin:
l5400:	defw l5400_fin,5400		;8a53   5400
	defb 0c0h,03ah	;8a57   BEEP:
	defb 08dh,00eh,014h,0cdh,03ah	;8a59   GOSUB52500:
	defb 08dh,00eh,038h,0c7h	;8a5e   GOSUB51000
	defb 000h
l5400_fin:
l5490:	defw l5490_fin,5490		;8a63   5490
	defb 083h	;8a67   NEXT
	defb 000h
l5490_fin:

; Los del enemigo, igual y sin preguntar
l5500:	defw l5500_fin,5500		;8a69   5500
	defb 082h,049h,0efh,011h,0d9h,046h,04dh	;8a6d   FORI=0TOFM
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;8a75   5510
	defb 08bh,042h,028h,049h,02ch,013h,029h,0efh,011h,0f7h,042h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;8a79   IFB(I,2)=0ORB(I,4)<1THEN
	defb 00eh,066h,017h	;8a8c   5990
	defb 000h
l5510_fin:
l5600:	defw l5600_fin,5600		;8a90   5600
	defb 08bh,042h,028h,049h,02ch,013h,029h,0efh,013h,0f7h,028h,042h,028h,049h,02ch,013h,029h,0efh,012h,0f6h,0ffh,088h,028h,012h	;8a94   IFB(I,2)=2OR(B(I,2)=1ANDRND(1)>.5)THEN
	defb 029h,0eeh,01dh,040h,050h,000h,000h,029h,0dah	;8aac
	defb 042h,028h,049h,02ch,013h,029h,0efh,011h,03ah	;8ab5   B(I,2)=0:
	defb 042h,028h,049h,02ch,014h,029h,0efh,011h	;8abe   B(I,3)=0
	defb 000h
l5600_fin:
l5990:	defw l5990_fin,5990		;8ac7   5990
	defb 083h	;8acb   NEXT
	defb 000h
l5990_fin:

; Los puntos del turno siguiente: dos por peloton vivo, para cada bando
l7000:	defw l7000_fin,7000		;8acd   7000
	defb 04dh,050h,0efh,011h,03ah	;8ad1   MP=0:
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh	;8ad6   FORI=0TO11
	defb 000h
l7000_fin:
l7010:	defw l7010_fin,7010		;8ade   7010
	defb 041h,028h,049h,02ch,019h,029h,0efh,011h,03ah	;8ae2   A(I,8)=0:
	defb 041h,028h,049h,02ch,014h,029h,0efh,011h,03ah	;8aeb   A(I,3)=0:
	defb 08bh,041h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;8af4   IFA(I,4)<1THEN
	defb 00eh,0b2h,01bh	;8afe   7090
	defb 000h
l7010_fin:
l7020:	defw l7020_fin,7020		;8b02   7020
	defb 04dh,050h,0efh,04dh,050h,0f1h,013h	;8b06   MP=MP+2
	defb 000h
l7020_fin:
l7090:	defw l7090_fin,7090		;8b0e   7090
	defb 083h	;8b12   NEXT
	defb 000h
l7090_fin:
l7100:	defw l7100_fin,7100		;8b14   7100
	defb 054h,050h,0efh,011h,03ah	;8b18   TP=0:
	defb 082h,049h,0efh,011h,0d9h,046h,04dh	;8b1d   FORI=0TOFM
	defb 000h
l7100_fin:
l7110:	defw l7110_fin,7110		;8b25   7110
	defb 042h,028h,049h,02ch,019h,029h,0efh,011h,03ah	;8b29   B(I,8)=0:
	defb 08bh,042h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;8b32   IFB(I,4)<1THEN
	defb 00eh,016h,01ch	;8b3c   7190
	defb 000h
l7110_fin:
l7120:	defw l7120_fin,7120		;8b40   7120
	defb 054h,050h,0efh,054h,050h,0f1h,013h	;8b44   TP=TP+2
	defb 000h
l7120_fin:
l7190:	defw l7190_fin,7190		;8b4c   7190
	defb 083h	;8b50   NEXT
	defb 000h
l7190_fin:

; Se acaba si un bando se queda sin nadie, si se ha tomado el cuartel o si el comandante se ha ido
l7200:	defw l7200_fin,7200		;8b52   7200
	defb 08bh,04dh,050h,0f0h,012h,0f7h,054h,050h,0f0h,012h,0dah	;8b56   IFMP<1ORTP<1THEN
	defb 00eh,040h,01fh	;8b61   8000
	defb 000h
l7200_fin:
l7300:	defw l7300_fin,7300		;8b65   7300
	defb 08bh,04dh,046h,0f0h,0eeh,011h,0dah	;8b69   IFMF<>0THEN
	defb 00eh,040h,01fh	;8b70   8000
	defb 000h
l7300_fin:

; Y tambien por tiempo: 45 turnos en combate real o 30 con trampas, mas dos por nivel, mas de 0 a 9 al azar que se vuelven a tirar cada turno
l7500:	defw l7500_fin,7500		;8b74   7500
	defb 054h,055h,0efh,054h,055h,0f1h,012h	;8b78   TU=TU+1
	defb 000h
l7500_fin:
l7510:	defw l7510_fin,7510		;8b80   7510
	defb 08bh,054h,055h,0eeh,028h,014h,0f2h,046h,046h,029h,0f3h,00fh,00fh,0f1h,046h,04ch,0f3h,013h,0f1h,0ffh,085h,028h,0ffh,088h	;8b84   IFTU>(3-FF)*15+FL*2+INT(RND(1)*10)THEN
	defb 028h,012h,029h,0f3h,00fh,00ah,029h,0dah	;8b9c
	defb 00eh,040h,01fh	;8ba4   8000
	defb 000h
l7510_fin:

; Otro turno
l7550:	defw l7550_fin,7550		;8ba8   7550
	defb 08dh,00eh,078h,0e6h,03ah	;8bac   GOSUB59000:
	defb 08dh,00eh,0dch,0e6h	;8bb1   GOSUB59100
	defb 000h
l7550_fin:
l7600:	defw l7600_fin,7600		;8bb6   7600
	defb 089h,00eh,0e8h,003h	;8bba   GOTO1000
	defb 000h
l7600_fin:

; A END: deja en 0xDD50 como ha acabado y los hombres que quedan de cada peloton
l8000:	defw l8000_fin,8000		;8bbf   8000
	defb 050h,0efh,00ch,050h,0ddh,03ah	;8bc3   P=&HDD50:
	defb 098h,050h,02ch,04dh,046h,03ah	;8bc9   POKEP,MF:
	defb 098h,050h,0f1h,012h,02ch,046h,04dh,03ah	;8bcf   POKEP+1,FM:
	defb 098h,050h,0f1h,013h,02ch,045h,04eh,03ah	;8bd7   POKEP+2,EN:
	defb 098h,050h,0f1h,014h,02ch,042h,04eh,03ah	;8bdf   POKEP+3,BN:
	defb 098h,050h,0f1h,015h,02ch,046h,046h	;8be7   POKEP+4,FF
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;8bef   8010
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;8bf3   FORI=0TO11:
	defb 098h,050h,0f1h,016h,0f1h,049h,02ch,041h,028h,049h,02ch,015h,029h,03ah	;8bfb   POKEP+5+I,A(I,4):
	defb 083h	;8c09   NEXT
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;8c0b   8020
	defb 082h,049h,0efh,011h,0d9h,046h,04dh,03ah	;8c0f   FORI=0TOFM:
	defb 098h,050h,0f1h,00fh,011h,0f1h,049h,02ch,042h,028h,049h,02ch,015h,029h,03ah	;8c17   POKEP+17+I,B(I,4):
	defb 083h	;8c26   NEXT
	defb 000h
l8020_fin:
l8900:	defw l8900_fin,8900		;8c28   8900
	defb 08ah,020h,022h,045h,04eh,044h,022h	;8c2c   RUN "END"
	defb 000h
l8900_fin:

; No llega nadie: RUN no vuelve
l8990:	defw l8990_fin,8990		;8c34   8990   (no se llega nunca)
	defb 081h	;8c38   END
	defb 000h
l8990_fin:

; TU ACCION. Cuenta los pelotones que aun pueden hacer algo; si no hay, se acabaron los puntos
l10000:	defw l10000_fin,10000		;8c3a   10000
	defb 046h,031h,0efh,011h,03ah	;8c3e   F1=0:
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh	;8c43   FORI=0TO11
	defb 000h
l10000_fin:
l10020:	defw l10020_fin,10020		;8c4b   10020
	defb 08bh,041h,028h,049h,02ch,019h,029h,0eeh,013h,0f7h,041h,028h,049h,02ch,015h,029h,0f0h,012h,0f7h,041h,028h,049h,02ch,013h	;8c4f   IFA(I,8)>2ORA(I,4)<1ORA(I,2)<>0ORA(I,3)=0THEN
	defb 029h,0f0h,0eeh,011h,0f7h,041h,028h,049h,02ch,014h,029h,0efh,011h,0dah	;8c67
	defb 00eh,038h,027h	;8c75   10040
	defb 000h
l10020_fin:
l10030:	defw l10030_fin,10030		;8c79   10030
	defb 046h,031h,0efh,046h,031h,0f1h,012h	;8c7d   F1=F1+1
	defb 000h
l10030_fin:
l10040:	defw l10040_fin,10040		;8c85   10040
	defb 083h,03ah	;8c89   NEXT:
	defb 08bh,046h,031h,0efh,011h,0dah	;8c8b   IFF1=0THEN
	defb 04dh,050h,0efh,011h,03ah	;8c91   MP=0:
	defb 08dh,00eh,0dch,0e6h,03ah	;8c96   GOSUB59100:
	defb 08eh	;8c9b   RETURN
	defb 000h
l10040_fin:

; Quien? De la A a la L; 0 deja pasar un punto y @ los deja pasar todos
l10050:	defw l10050_fin,10050		;8c9d   10050
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;8ca1   PSET(16,140):
	defb 091h,023h,012h,02ch,022h,0c4h,0deh,0c9h,0cch,0deh,0c0h,0b2h,0cdh,020h,0d2h,0b2h,0dah,0b2h,03fh,020h,041h,02dh,04ch,022h	;8caa   PRINT#1,"ト゛ノフ゛タイヘ メイレイ? A-L";
	defb 03bh	;8cc2
	defb 000h
l10050_fin:
;     A que peloton se lo mandas? A-L
l10060:	defw l10060_fin,10060		;8cc4   10060
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;8cc8   PSET(16,148):
	defb 091h,023h,012h,02ch,022h,05bh,040h,05dh,03dh,041h,06ch,06ch,020h,050h,061h,073h,073h,02ch,05bh,030h,05dh,03dh,050h,061h	;8cd1   PRINT#1,"[@]=All Pass,[0]=Pass1";
	defb 073h,073h,031h,022h,03bh	;8ce9
	defb 000h
l10060_fin:
;     [@] pasar todos, [0] pasar uno
l10100:	defw l10100_fin,10100		;8cef   10100
	defb 047h,046h,0efh,012h,03ah	;8cf3   GF=1:
	defb 08dh,00eh,0c0h,0dah,03ah	;8cf8   GOSUB56000:
	defb 047h,046h,0efh,011h,03ah	;8cfd   GF=0:
	defb 08bh,049h,024h,0efh,022h,030h,022h,0dah	;8d02   IFI$="0"THEN
	defb 04dh,050h,0efh,04dh,050h,0f2h,012h,03ah	;8d0a   MP=MP-1:
	defb 08dh,00eh,0dch,0e6h,03ah	;8d12   GOSUB59100:
	defb 089h,00eh,0b0h,036h	;8d17   GOTO14000
	defb 000h
l10100_fin:
l10105:	defw l10105_fin,10105		;8d1c   10105
	defb 08bh,049h,024h,0efh,022h,02fh,022h,0dah	;8d20   IFI$="/"THEN
	defb 08dh,00eh,090h,0e2h,03ah	;8d28   GOSUB58000:
	defb 089h,00eh,074h,027h	;8d2d   GOTO10100
	defb 000h
l10105_fin:
l10110:	defw l10110_fin,10110		;8d32   10110
	defb 08bh,049h,024h,0eeh,0efh,022h,061h,022h,0f6h,049h,024h,0f0h,0efh,022h,06ch,022h,0dah	;8d36   IFI$>="a"ANDI$<="l"THEN
	defb 049h,024h,0efh,0ffh,096h,028h,0ffh,095h,028h,049h,024h,029h,0f2h,00fh,020h,029h	;8d47   I$=CHR$(ASC(I$)-32)
	defb 000h
l10110_fin:
l10120:	defw l10120_fin,10120		;8d58   10120
	defb 08bh,049h,024h,0f0h,022h,040h,022h,0f7h,049h,024h,0eeh,022h,04ch,022h,0dah	;8d5c   IFI$<"@"ORI$>"L"THEN
	defb 00eh,074h,027h	;8d6b   10100
	defb 000h
l10120_fin:
l10130:	defw l10130_fin,10130		;8d6f   10130
	defb 04dh,0efh,0ffh,095h,028h,049h,024h,029h,0f2h,00fh,041h,03ah	;8d73   M=ASC(I$)-65:
	defb 08bh,04dh,0efh,0f2h,012h,0dah	;8d7f   IFM=-1THEN
	defb 04dh,050h,0efh,011h,03ah	;8d85   MP=0:
	defb 08dh,00eh,0dch,0e6h,03ah	;8d8a   GOSUB59100:
	defb 089h,00eh,0b0h,036h	;8d8f   GOTO14000
	defb 000h
l10130_fin:
l10140:	defw l10140_fin,10140		;8d94   10140
	defb 08bh,041h,028h,04dh,02ch,019h,029h,0eeh,012h,0f7h,041h,028h,04dh,02ch,015h,029h,0f0h,012h,0f7h,041h,028h,04dh,02ch,013h	;8d98   IFA(M,8)>1ORA(M,4)<1ORA(M,2)<>0ORA(M,3)=0THEN
	defb 029h,0f0h,0eeh,011h,0f7h,041h,028h,04dh,02ch,014h,029h,0efh,011h,0dah	;8db0
	defb 0c0h,03ah	;8dbe   BEEP:
	defb 089h,00eh,074h,027h	;8dc0   GOTO10100
	defb 000h
l10140_fin:

; Lo ensenia en la ventana
l10200:	defw l10200_fin,10200		;8dc5   10200
	defb 08dh,00eh,038h,0c7h,03ah	;8dc9   GOSUB51000:
	defb 08dh,00eh,0b4h,0dch	;8dce   GOSUB56500
	defb 000h
l10200_fin:
l10205:	defw l10205_fin,10205		;8dd3   10205
	defb 047h,047h,0efh,04dh,03ah	;8dd7   GG=M:
	defb 08dh,00eh,060h,0eah	;8ddc   GOSUB60000
	defb 000h
l10205_fin:
l10210:	defw l10210_fin,10210		;8de1   10210
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;8de5   PSET(16,140):
	defb 091h,023h,012h,02ch,041h,024h,028h,04dh,029h,03bh,022h,020h,0cdh,0c9h,020h,0d2h,0b2h,0dah,0b2h,022h,03bh	;8dee   PRINT#1,A$(M);" ヘノ メイレイ";
	defb 000h
l10210_fin:
;     : ordenes

; Lo que hace depende de su orden: 1 busca dos veces, 3 se mueve dos veces, 4 dispara una y gasta dos puntos, y 2 hace una cosa y la otra, en el orden que se quiera
l10220:	defw l10220_fin,10220		;8e04   10220
	defb 03ah,08fh,0e6h	;8e08   '
	defb 000h
l10220_fin:
l10230:	defw l10230_fin,10230		;8e0c   10230
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;8e10   PSET(16,156):
	defb 08bh,041h,028h,04dh,02ch,014h,029h,0efh,013h,0f6h,041h,028h,04dh,02ch,019h,029h,0efh,011h,0dah	;8e19   IFA(M,3)=2ANDA(M,8)=0THEN
	defb 00eh,03ch,028h	;8e2c   10300
	defb 000h
l10230_fin:
l10240:	defw l10240_fin,10240		;8e30   10240
	defb 08bh,041h,028h,04dh,02ch,014h,029h,0efh,012h,0dah	;8e34   IFA(M,3)=1THEN
	defb 04eh,0efh,012h,03ah	;8e3e   N=1:
	defb 091h,023h,012h,02ch,022h,0bbh,0b8h,0c3h,0b7h,021h,022h,03bh,03ah	;8e42   PRINT#1,"サクテキ!";:
	defb 089h,00eh,004h,029h	;8e4f   GOTO10500
	defb 000h
l10240_fin:
;     Buscar!
l10250:	defw l10250_fin,10250		;8e54   10250
	defb 08bh,041h,028h,04dh,02ch,014h,029h,0efh,014h,0dah	;8e58   IFA(M,3)=3THEN
	defb 04eh,0efh,013h,03ah	;8e62   N=2:
	defb 091h,023h,012h,02ch,022h,0b2h,0c4h,0deh,0b3h,021h,022h,03bh,03ah	;8e66   PRINT#1,"イト゛ウ!";:
	defb 089h,00eh,004h,029h	;8e73   GOTO10500
	defb 000h
l10250_fin:
;     Moverse!
l10260:	defw l10260_fin,10260		;8e78   10260
	defb 08bh,041h,028h,04dh,02ch,014h,029h,0efh,015h,0dah	;8e7c   IFA(M,3)=4THEN
	defb 04eh,0efh,014h,03ah	;8e86   N=3:
	defb 04dh,050h,0efh,04dh,050h,0f2h,012h,03ah	;8e8a   MP=MP-1:
	defb 091h,023h,012h,02ch,022h,0bch,0ach,0b9h,0deh,0b7h,021h,022h,03bh,03ah	;8e92   PRINT#1,"シャケ゛キ!";:
	defb 089h,00eh,004h,029h	;8ea0   GOTO10500
	defb 000h
l10260_fin:
;     Fuego!
l10270:	defw l10270_fin,10270		;8ea5   10270
	defb 08bh,041h,028h,04dh,02ch,014h,029h,0efh,013h,0f6h,041h,028h,04dh,02ch,019h,029h,0efh,012h,0dah	;8ea9   IFA(M,3)=2ANDA(M,8)=1THEN
	defb 04eh,0efh,012h,03ah	;8ebc   N=1:
	defb 091h,023h,012h,02ch,022h,0bbh,0b8h,0c3h,0b7h,021h,022h,03bh,03ah	;8ec0   PRINT#1,"サクテキ!";:
	defb 089h,00eh,004h,029h	;8ecd   GOTO10500
	defb 000h
l10270_fin:
;     Buscar!
l10280:	defw l10280_fin,10280		;8ed2   10280
	defb 08bh,041h,028h,04dh,02ch,014h,029h,0efh,013h,0f6h,041h,028h,04dh,02ch,019h,029h,0efh,0f2h,012h,0dah	;8ed6   IFA(M,3)=2ANDA(M,8)=-1THEN
	defb 04eh,0efh,013h,03ah	;8eea   N=2:
	defb 091h,023h,012h,02ch,022h,0b2h,0c4h,0deh,0b3h,021h,022h,03bh,03ah	;8eee   PRINT#1,"イト゛ウ!";:
	defb 089h,00eh,004h,029h	;8efb   GOTO10500
	defb 000h
l10280_fin:
;     Moverse!
l10300:	defw l10300_fin,10300		;8f00   10300
	defb 091h,023h,012h,02ch,022h,05bh,031h,05dh,0bbh,0b8h,0c3h,0b7h,020h,02ch,020h,05bh,032h,05dh,0b2h,0c4h,0deh,0b3h,03fh,022h	;8f04   PRINT#1,"[1]サクテキ , [2]イト゛ウ?";
	defb 03bh	;8f1c
	defb 000h
l10300_fin:
;     [1] buscar o [2] moverse?
l10310:	defw l10310_fin,10310		;8f1e   10310
	defb 08dh,00eh,050h,0c3h,03ah	;8f22   GOSUB50000:
	defb 08bh,049h,024h,0f0h,022h,031h,022h,0f7h,049h,024h,0eeh,022h,032h,022h,0dah	;8f27   IFI$<"1"ORI$>"2"THEN
	defb 00eh,046h,028h	;8f36   10310
	defb 000h
l10310_fin:
l10320:	defw l10320_fin,10320		;8f3a   10320
	defb 04eh,0efh,0ffh,094h,028h,049h,024h,029h	;8f3e   N=VAL(I$)
	defb 000h
l10320_fin:
l10330:	defw l10330_fin,10330		;8f47   10330
	defb 08bh,04eh,0efh,013h,0dah	;8f4b   IFN=2THEN
	defb 041h,028h,04dh,02ch,019h,029h,0efh,012h	;8f50   A(M,8)=1
	defb 03ah,0a1h,041h,028h,04dh,02ch,019h,029h,0efh,0f2h,012h	;8f58   ELSEA(M,8)=-1
	defb 000h
l10330_fin:
l10340:	defw l10340_fin,10340		;8f64   10340
	defb 089h,00eh,00eh,029h	;8f68   GOTO10510
	defb 000h
l10340_fin:

; Apunta la accion y gasta un punto
l10500:	defw l10500_fin,10500		;8f6d   10500
	defb 08dh,00eh,040h,0ceh,03ah	;8f71   GOSUB52800:
	defb 041h,028h,04dh,02ch,019h,029h,0efh,0ffh,086h,028h,041h,028h,04dh,02ch,019h,029h,029h,0f1h,012h,03ah	;8f76   A(M,8)=ABS(A(M,8))+1:
	defb 08bh,04eh,0efh,014h,0dah	;8f8a   IFN=3THEN
	defb 041h,028h,04dh,02ch,019h,029h,0efh,013h	;8f8f   A(M,8)=2
	defb 000h
l10500_fin:
l10510:	defw l10510_fin,10510		;8f98   10510
	defb 044h,055h,0efh,04dh,03ah	;8f9c   DU=M:
	defb 08dh,00eh,040h,0e7h	;8fa1   GOSUB59200
	defb 000h
l10510_fin:
l10520:	defw l10520_fin,10520		;8fa6   10520
	defb 04dh,050h,0efh,04dh,050h,0f2h,012h,03ah	;8faa   MP=MP-1:
	defb 08dh,00eh,0dch,0e6h	;8fb2   GOSUB59100
	defb 000h
l10520_fin:

; Llega la orden? Muerto el comandante, falla una de cada cuatro. Vivo pero lejos (si las casillas de diferencia en X por las de diferencia en Y pasan de 100), fallan nueve de cada diez. La accion se pierde igual
l10530:	defw l10530_fin,10530		;8fb7   10530
	defb 08bh,041h,028h,011h,02ch,015h,029h,0f0h,012h,0f6h,0ffh,088h,028h,012h,029h,0f0h,01dh,040h,025h,000h,000h,0dah	;8fbb   IFA(0,4)<1ANDRND(1)<.25THEN
	defb 00eh,05eh,029h	;8fd1   10590
	defb 000h
l10530_fin:
l10540:	defw l10540_fin,10540		;8fd5   10540
	defb 08bh,041h,028h,011h,02ch,015h,029h,0eeh,011h,0f6h,0ffh,086h,028h,041h,028h,04dh,02ch,016h,029h,0f2h,041h,028h,011h,02ch	;8fd9   IFA(0,4)>0ANDABS(A(M,5)-A(0,5))*ABS(A(M,6)-A(0,6))>100ANDRND(1)>.1THEN
	defb 016h,029h,029h,0f3h,0ffh,086h,028h,041h,028h,04dh,02ch,017h,029h,0f2h,041h,028h,011h,02ch,017h,029h,029h,0eeh,00fh,064h	;8ff1
	defb 0f6h,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,010h,000h,000h,0dah	;9009
	defb 00eh,05eh,029h	;9016   10590
	defb 000h
l10540_fin:
l10550:	defw l10550_fin,10550		;901a   10550
	defb 089h,00eh,068h,029h	;901e   GOTO10600
	defb 000h
l10550_fin:
l10590:	defw l10590_fin,10590		;9023   10590
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;9027   PSET(16,172):
	defb 091h,023h,012h,02ch,022h,0d2h,0b2h,0dah,0b2h,020h,0c4h,0b3h,0c0h,0c2h,0beh,0bdh,0deh,021h,022h,03bh,03ah	;9030   PRINT#1,"メイレイ トウタツセス゛!";:
	defb 0c0h,03ah	;9045   BEEP:
	defb 08dh,00eh,014h,0cdh,03ah	;9047   GOSUB52500:
	defb 08dh,00eh,038h,0c7h,03ah	;904c   GOSUB51000:
	defb 08eh	;9051   RETURN
	defb 000h
l10590_fin:
;     La orden no ha llegado!

; Buscar, moverse o disparar
l10600:	defw l10600_fin,10600		;9053   10600
	defb 046h,05ah,0efh,0f2h,012h,03ah	;9057   FZ=-1:
	defb 095h,020h,04eh,020h,08dh,00eh,020h,04eh,02ch,00eh,0a8h,061h,02ch,00eh,030h,075h	;905d   ON N GOSUB20000,25000,30000
	defb 000h
l10600_fin:

; Si al buscar se ha visto a un enemigo, pueden tirarle los que tienen orden de disparar y estan a ocho casillas o menos con la linea de tiro libre
l10700:	defw l10700_fin,10700		;906e   10700
	defb 08bh,04dh,050h,0eeh,011h,0f6h,046h,05ah,0f0h,0eeh,0f2h,012h,0dah	;9072   IFMP>0ANDFZ<>-1THEN
	defb 00eh,030h,02ah	;907f   10800
	defb 000h
l10700_fin:
l10710:	defw l10710_fin,10710		;9083   10710
	defb 089h,00eh,0b0h,036h	;9087   GOTO14000
	defb 000h
l10710_fin:
l10800:	defw l10800_fin,10800		;908c   10800
	defb 046h,0efh,011h,03ah	;9090   F=0:
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;9094   FORI=0TO11:
	defb 044h,028h,049h,029h,0efh,011h	;909c   D(I)=0
	defb 000h
l10800_fin:
l10810:	defw l10810_fin,10810		;90a3   10810
	defb 08bh,041h,028h,049h,02ch,012h,029h,0f0h,012h,0f7h,041h,028h,049h,02ch,019h,029h,0eeh,012h,0f7h,041h,028h,049h,02ch,015h	;90a7   IFA(I,1)<1ORA(I,8)>1ORA(I,4)<1ORA(I,2)<>0ORA(I,3)<>4THEN
	defb 029h,0f0h,012h,0f7h,041h,028h,049h,02ch,013h,029h,0f0h,0eeh,011h,0f7h,041h,028h,049h,02ch,014h,029h,0f0h,0eeh,015h,0dah	;90bf
	defb 00eh,08ah,02ah	;90d7   10890
	defb 000h
l10810_fin:
l10820:	defw l10820_fin,10820		;90db   10820
	defb 08bh,0ffh,086h,028h,042h,028h,046h,05ah,02ch,016h,029h,0f2h,041h,028h,049h,02ch,016h,029h,029h,0eeh,019h,0f7h,0ffh,086h	;90df   IFABS(B(FZ,5)-A(I,5))>8ORABS(B(FZ,6)-A(I,6))>8THEN
	defb 028h,042h,028h,046h,05ah,02ch,017h,029h,0f2h,041h,028h,049h,02ch,017h,029h,029h,0eeh,019h,0dah	;90f7
	defb 00eh,08ah,02ah	;910a   10890
	defb 000h
l10820_fin:
l10830:	defw l10830_fin,10830		;910e   10830
	defb 04ch,052h,0efh,011h,03ah	;9112   LR=0:
	defb 041h,031h,0efh,041h,028h,049h,02ch,016h,029h,03ah	;9117   A1=A(I,5):
	defb 041h,032h,0efh,041h,028h,049h,02ch,017h,029h,03ah	;9121   A2=A(I,6):
	defb 041h,033h,0efh,042h,028h,046h,05ah,02ch,016h,029h,03ah	;912b   A3=B(FZ,5):
	defb 041h,034h,0efh,042h,028h,046h,05ah,02ch,017h,029h,03ah	;9136   A4=B(FZ,6):
	defb 08dh,00eh,0b4h,0c3h,03ah	;9141   GOSUB50100:
	defb 08bh,04ch,052h,0f0h,0eeh,011h,0dah	;9146   IFLR<>0THEN
	defb 00eh,08ah,02ah	;914d   10890
	defb 000h
l10830_fin:
l10850:	defw l10850_fin,10850		;9151   10850
	defb 044h,028h,049h,029h,0efh,012h,03ah	;9155   D(I)=1:
	defb 046h,0efh,046h,0f1h,012h	;915c   F=F+1
	defb 000h
l10850_fin:
l10890:	defw l10890_fin,10890		;9162   10890
	defb 083h,03ah	;9166   NEXT:
	defb 08bh,046h,0efh,011h,0dah	;9168   IFF=0THEN
	defb 00eh,0b0h,036h	;916d   14000
	defb 000h
l10890_fin:

; Se pregunta uno a uno. Cada hombre suma 4 tiros, y 10 con ametralladora
l11000:	defw l11000_fin,11000		;9171   11000
	defb 0c0h,03ah	;9175   BEEP:
	defb 08dh,00eh,038h,0c7h	;9177   GOSUB51000
	defb 000h
l11000_fin:
l11010:	defw l11010_fin,11010		;917c   11010
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;9180   PSET(16,140):
	defb 091h,023h,012h,02ch,0e4h,022h,058h,03dh,023h,023h,020h,059h,03dh,023h,023h,020h,0c9h,0c3h,0b7h,0c6h,0c0h,0b2h,0bch,022h	;9189   PRINT#1,USING"X=## Y=## ノテキニタイシ";B(FZ,5),B(FZ,6)
	defb 03bh,042h,028h,046h,05ah,02ch,016h,029h,02ch,042h,028h,046h,05ah,02ch,017h,029h	;91a1
	defb 000h
l11010_fin:
;     Contra el enemigo de X=## Y=##
l11020:	defw l11020_fin,11020		;91b2   11020
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;91b6   PSET(16,148):
	defb 091h,023h,012h,02ch,0e4h,022h,0dch,0b6h,0deh,020h,023h,023h,020h,0cch,0deh,0c0h,0b2h,0b6h,0deh,020h,0bah,0b3h,0b9h,0deh	;91bf   PRINT#1,USING"ワカ゛ ## フ゛タイカ゛ コウケ゛キカノウ";F
	defb 0b7h,0b6h,0c9h,0b3h,022h,03bh,046h	;91d7
	defb 000h
l11020_fin:
;     pueden atacar ## pelotones nuestros
l11100:	defw l11100_fin,11100		;91df   11100
	defb 042h,050h,0efh,011h,03ah	;91e3   BP=0:
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;91e8   FORI=0TO11:
	defb 08bh,044h,028h,049h,029h,0efh,011h,0dah	;91f0   IFD(I)=0THEN
	defb 00eh,0b6h,02bh	;91f8   11190
	defb 000h
l11100_fin:
l11120:	defw l11120_fin,11120		;91fc   11120
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;9200   PSET(16,156):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,022h,0bah,0b3h,0b9h,0deh,0b7h,0bbh,0ddh,0b6h,03fh,020h,05bh,059h,05dh	;9209   PRINT#1,A$(I);"コウケ゛キサンカ? [Y]or[N]";
	defb 06fh,072h,05bh,04eh,05dh,022h,03bh	;9221
	defb 000h
l11120_fin:
;     : se suma al ataque? [Y] si, [N] no
l11130:	defw l11130_fin,11130		;9229   11130
	defb 08dh,00eh,050h,0c3h,03ah	;922d   GOSUB50000:
	defb 08bh,049h,024h,0efh,022h,06eh,022h,0f7h,049h,024h,0efh,022h,04eh,022h,0dah	;9232   IFI$="n"ORI$="N"THEN
	defb 044h,028h,049h,029h,0efh,011h,03ah	;9241   D(I)=0:
	defb 089h,00eh,0b6h,02bh	;9248   GOTO11190
	defb 000h
l11130_fin:
l11140:	defw l11140_fin,11140		;924d   11140
	defb 08bh,049h,024h,0f0h,0eeh,022h,079h,022h,0f6h,049h,024h,0f0h,0eeh,022h,059h,022h,0dah	;9251   IFI$<>"y"ANDI$<>"Y"THEN
	defb 00eh,07ah,02bh	;9262   11130
	defb 000h
l11140_fin:
l11150:	defw l11150_fin,11150		;9266   11150
	defb 04dh,050h,0efh,04dh,050h,0f2h,012h,03ah	;926a   MP=MP-1:
	defb 08dh,00eh,0dch,0e6h,03ah	;9272   GOSUB59100:
	defb 08bh,04dh,050h,0f0h,012h,0dah	;9277   IFMP<1THEN
	defb 049h,0efh,00fh,00bh,03ah	;927d   I=11:
	defb 089h,00eh,0b6h,02bh	;9282   GOTO11190
	defb 000h
l11150_fin:
l11160:	defw l11160_fin,11160		;9287   11160
	defb 041h,028h,049h,02ch,012h,029h,0efh,041h,028h,049h,02ch,012h,029h,0f2h,012h,03ah	;928b   A(I,1)=A(I,1)-1:
	defb 041h,028h,049h,02ch,019h,029h,0efh,013h,03ah	;929b   A(I,8)=2:
	defb 044h,055h,0efh,049h,03ah	;92a4   DU=I:
	defb 08dh,00eh,0a4h,0e7h,03ah	;92a9   GOSUB59300:
	defb 08dh,00eh,040h,0e7h,03ah	;92ae   GOSUB59200:
	defb 0c2h,028h,01ch,00ah,001h,02ch,049h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;92b3   PSET(266,I*8+96):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,03ah	;92c1   PRINT#1,A$(I);:
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,05ah,05ah,020h,0dah	;92cc   IFRND(1)<ZZ THEN
	defb 041h,028h,049h,02ch,01ah,029h,0efh,012h	;92d7   A(I,9)=1
	defb 000h
l11160_fin:
l11170:	defw l11170_fin,11170		;92e0   11170
	defb 042h,050h,0efh,042h,050h,0f1h,041h,028h,049h,02ch,015h,029h,0f3h,015h,03ah	;92e4   BP=BP+A(I,4)*4:
	defb 08bh,049h,0eeh,01ah,0dah	;92f3   IFI>9THEN
	defb 042h,050h,0efh,042h,050h,0f1h,041h,028h,049h,02ch,015h,029h,0f3h,017h	;92f8   BP=BP+A(I,4)*6
	defb 000h
l11170_fin:
l11190:	defw l11190_fin,11190		;9307   11190
	defb 083h	;930b   NEXT
	defb 000h
l11190_fin:

; Y se dispara. Pero se dispara a la casilla FX,FY, que aqui es el recuadro donde se ha buscado (de 1 a 12), no la casilla del enemigo
l11200:	defw l11200_fin,11200		;930d   11200
	defb 08bh,042h,050h,0efh,011h,0dah	;9311   IFBP=0THEN
	defb 00eh,0b0h,036h	;9317   14000
	defb 000h
l11200_fin:
l11300:	defw l11300_fin,11300		;931b   11300
	defb 08dh,00eh,040h,09ch	;931f   GOSUB40000
	defb 000h
l11300_fin:

; Repinta la ventana y vuelve
l14000:	defw l14000_fin,14000		;9324   14000
	defb 08bh,04dh,050h,0f0h,012h,0dah	;9328   IFMP<1THEN
	defb 08dh,00eh,0a8h,0deh	;932e   GOSUB57000
	defb 000h
l14000_fin:
l14100:	defw l14100_fin,14100		;9333   14100
	defb 08dh,00eh,038h,0c7h,03ah	;9337   GOSUB51000:
	defb 08eh	;933c   RETURN
	defb 000h
l14100_fin:

; LA ACCION DEL ENEMIGO. Un peloton al azar entre los que pueden
l15000:	defw l15000_fin,15000		;933e   15000
	defb 04ah,0efh,011h,03ah	;9342   J=0:
	defb 082h,049h,0efh,011h,0d9h,046h,04dh,03ah	;9346   FORI=0TOFM:
	defb 045h,028h,049h,029h,0efh,011h,03ah	;934e   E(I)=0:
	defb 08bh,042h,028h,049h,02ch,013h,029h,0f0h,0eeh,011h,0f7h,042h,028h,049h,02ch,019h,029h,0eeh,012h,0f7h,042h,028h,049h,02ch	;9355   IFB(I,2)<>0ORB(I,8)>1ORB(I,4)<1THEN
	defb 015h,029h,0f0h,012h,0dah	;936d
	defb 00eh,0f2h,03ah	;9372   15090
	defb 000h
l15000_fin:
l15010:	defw l15010_fin,15010		;9376   15010
	defb 04ah,0efh,012h,03ah	;937a   J=1:
	defb 045h,028h,049h,029h,0efh,012h	;937e   E(I)=1
	defb 000h
l15010_fin:
l15090:	defw l15090_fin,15090		;9385   15090
	defb 083h	;9389   NEXT
	defb 000h
l15090_fin:
l15100:	defw l15100_fin,15100		;938b   15100
	defb 08bh,04ah,0efh,011h,0dah	;938f   IFJ=0THEN
	defb 054h,050h,0efh,011h,03ah	;9394   TP=0:
	defb 08eh	;9399   RETURN
	defb 000h
l15100_fin:
l15110:	defw l15110_fin,15110		;939b   15110
	defb 04dh,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,028h,046h,04dh,0f1h,012h,029h,029h,03ah	;939f   M=INT(RND(1)*(FM+1)):
	defb 08bh,045h,028h,04dh,029h,0efh,011h,0dah	;93b2   IFE(M)=0THEN
	defb 00eh,006h,03bh	;93ba   15110
	defb 000h
l15110_fin:

; Un punto, y segun su orden
l15200:	defw l15200_fin,15200		;93be   15200
	defb 042h,028h,04dh,02ch,019h,029h,0efh,042h,028h,04dh,02ch,019h,029h,0f1h,012h,03ah	;93c2   B(M,8)=B(M,8)+1:
	defb 054h,050h,0efh,054h,050h,0f2h,012h	;93d2   TP=TP-1
	defb 000h
l15200_fin:
l15220:	defw l15220_fin,15220		;93da   15220
	defb 08bh,042h,028h,04dh,02ch,014h,029h,0efh,012h,0dah	;93de   IFB(M,3)=1THEN
	defb 00eh,0c4h,03bh	;93e8   15300
	defb 000h
l15220_fin:
l15230:	defw l15230_fin,15230		;93ec   15230
	defb 08bh,042h,028h,04dh,02ch,014h,029h,0efh,014h,0dah	;93f0   IFB(M,3)=3THEN
	defb 00eh,0f0h,03ch	;93fa   15600
	defb 000h
l15230_fin:
l15240:	defw l15240_fin,15240		;93fe   15240
	defb 08bh,042h,028h,04dh,02ch,014h,029h,0efh,015h,0dah	;9402   IFB(M,3)=4THEN
	defb 00eh,080h,03eh	;940c   16000
	defb 000h
l15240_fin:
l15250:	defw l15250_fin,15250		;9410   15250
	defb 08eh	;9414   RETURN
	defb 000h
l15250_fin:

; Busca en un recuadro de tres por tres a dos recuadros como mucho, al azar. Ve al 80 por ciento de los que haya, y a la mitad de los clavados. La linea de tiro no le importa
l15300:	defw l15300_fin,15300		;9416   15300
	defb 053h,058h,0efh,028h,042h,028h,04dh,02ch,016h,029h,0f1h,013h,029h,0fch,014h,03ah	;941a   SX=(B(M,5)+2)\3:
	defb 053h,059h,0efh,028h,042h,028h,04dh,02ch,017h,029h,0f1h,013h,029h,0fch,014h	;942a   SY=(B(M,6)+2)\3
	defb 000h
l15300_fin:
l15310:	defw l15310_fin,15310		;943a   15310
	defb 053h,058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,029h,0f2h,013h,0f1h,053h,058h,03ah	;943e   SX=INT(RND(1)*5)-2+SX:
	defb 053h,059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,029h,0f2h,013h,0f1h,053h,059h	;9452   SY=INT(RND(1)*5)-2+SY
	defb 000h
l15310_fin:
l15320:	defw l15320_fin,15320		;9466   15320
	defb 08bh,053h,058h,0f0h,012h,0f7h,053h,058h,0eeh,00fh,00ch,0f7h,053h,059h,0f0h,012h,0f7h,053h,059h,0eeh,00fh,00ch,0dah	;946a   IFSX<1ORSX>12ORSY<1ORSY>12THEN
	defb 08eh	;9481   RETURN
	defb 000h
l15320_fin:
l15330:	defw l15330_fin,15330		;9483   15330
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh	;9487   FORI=0TO11
	defb 000h
l15330_fin:
l15340:	defw l15340_fin,15340		;948f   15340
	defb 08bh,041h,028h,049h,02ch,015h,029h,0f0h,012h,0f7h,028h,041h,028h,049h,02ch,016h,029h,0f1h,013h,029h,0fch,014h,0f0h,0eeh	;9493   IFA(I,4)<1OR(A(I,5)+2)\3<>SX OR(A(I,6)+2)\3<>SY THEN
	defb 053h,058h,020h,0f7h,028h,041h,028h,049h,02ch,017h,029h,0f1h,013h,029h,0fch,014h,0f0h,0eeh,053h,059h,020h,0dah	;94ab
	defb 00eh,01eh,03ch	;94c1   15390
	defb 000h
l15340_fin:
l15350:	defw l15350_fin,15350		;94c5   15350
	defb 08bh,041h,028h,049h,02ch,013h,029h,0f0h,0eeh,011h,0dah	;94c9   IFA(I,2)<>0THEN
	defb 020h,08bh,0ffh,088h,028h,012h,029h,0f0h,01dh,040h,050h,000h,000h,0dah	;94d4    IFRND(1)<.5THEN
	defb 041h,028h,049h,02ch,01ah,029h,0efh,012h,03ah	;94e2   A(I,9)=1:
	defb 089h,00eh,01eh,03ch	;94eb   GOTO15390
	defb 03ah,0a1h,00eh,01eh,03ch	;94ef   ELSE15390
	defb 000h
l15350_fin:
l15360:	defw l15360_fin,15360		;94f5   15360
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,01dh,040h,080h,000h,000h,0dah	;94f9   IFRND(1)<.8THEN
	defb 041h,028h,049h,02ch,01ah,029h,0efh,012h	;9506   A(I,9)=1
	defb 000h
l15360_fin:
l15390:	defw l15390_fin,15390		;950f   15390
	defb 083h,03ah	;9513   NEXT:
	defb 08eh	;9515   RETURN
	defb 000h
l15390_fin:

; Huye: hacia arriba, en linea recta
l15600:	defw l15600_fin,15600		;9517   15600
	defb 08bh,042h,028h,04dh,02ch,011h,029h,0efh,0f2h,012h,0dah	;951b   IFB(M,0)=-1THEN
	defb 053h,059h,0efh,0f2h,012h,03ah	;9526   SY=-1:
	defb 053h,058h,0efh,011h,03ah	;952c   SX=0:
	defb 089h,00eh,022h,03dh	;9531   GOTO15650
	defb 000h
l15600_fin:

; Hacia un peloton tuyo (de -10 para abajo) o hacia un companiero, un paso
l15605:	defw l15605_fin,15605		;9536   15605
	defb 053h,053h,0efh,042h,028h,04dh,02ch,011h,029h,03ah	;953a   SS=B(M,0):
	defb 08bh,053h,053h,0f0h,0f2h,012h,0dah	;9544   IFSS<-1THEN
	defb 053h,053h,0efh,0ffh,085h,028h,028h,0f2h,012h,0f3h,053h,053h,029h,0f4h,00fh,00ah,029h,0f2h,012h,03ah	;954b   SS=INT((-1*SS)/10)-1:
	defb 08bh,053h,053h,0eeh,0efh,011h,0f6h,053h,053h,0f0h,00fh,00ch,0dah	;955f   IFSS>=0ANDSS<12THEN
	defb 053h,059h,0efh,0ffh,084h,028h,041h,028h,053h,053h,02ch,017h,029h,0f2h,042h,028h,04dh,02ch,017h,029h,029h,03ah	;956c   SY=SGN(A(SS,6)-B(M,6)):
	defb 053h,058h,0efh,0ffh,084h,028h,041h,028h,053h,053h,02ch,016h,029h,0f2h,042h,028h,04dh,02ch,016h,029h,029h,03ah	;9582   SX=SGN(A(SS,5)-B(M,5)):
	defb 089h,00eh,022h,03dh	;9598   GOTO15650
	defb 03ah,0a1h,00eh,040h,03dh	;959c   ELSE15680
	defb 000h
l15605_fin:
l15610:	defw l15610_fin,15610		;95a2   15610
	defb 053h,053h,0efh,042h,028h,04dh,02ch,011h,029h,03ah	;95a6   SS=B(M,0):
	defb 053h,059h,0efh,0ffh,084h,028h,042h,028h,053h,053h,02ch,017h,029h,0f2h,042h,028h,04dh,02ch,017h,029h,029h,03ah	;95b0   SY=SGN(B(SS,6)-B(M,6)):
	defb 053h,058h,0efh,0ffh,084h,028h,042h,028h,053h,053h,02ch,016h,029h,0f2h,042h,028h,04dh,02ch,016h,029h,029h	;95c6   SX=SGN(B(SS,5)-B(M,5))
	defb 000h
l15610_fin:

; Si hay rio o se sale, un paso al azar, hasta quince intentos
l15650:	defw l15650_fin,15650		;95dc   15650
	defb 049h,0efh,011h	;95e0   I=0
	defb 000h
l15650_fin:
l15660:	defw l15660_fin,15660		;95e4   15660
	defb 08bh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,053h,059h,0f1h,042h,028h,04dh,02ch,017h,029h,0f2h,012h,029h,0f3h,00fh,024h	;95e8   IFVPEEK(&HF000+(SY+B(M,6)-1)*36+SX+B(M,5)-1)<>3ANDB(M,5)+SX<37ANDB(M,5)+SX>0ANDB(M,6)+SY<37THEN
	defb 0f1h,053h,058h,0f1h,042h,028h,04dh,02ch,016h,029h,0f2h,012h,029h,0f0h,0eeh,014h,0f6h,042h,028h,04dh,02ch,016h,029h,0f1h	;9600
	defb 053h,058h,0f0h,00fh,025h,0f6h,042h,028h,04dh,02ch,016h,029h,0f1h,053h,058h,0eeh,011h,0f6h,042h,028h,04dh,02ch,017h,029h	;9618
	defb 0f1h,053h,059h,0f0h,00fh,025h,0dah	;9630
	defb 00eh,054h,03dh	;9637   15700
	defb 000h
l15660_fin:
l15670:	defw l15670_fin,15670		;963b   15670
	defb 049h,0efh,049h,0f1h,012h,03ah	;963f   I=I+1:
	defb 08bh,049h,0eeh,00fh,00fh,0dah	;9645   IFI>15THEN
	defb 08eh	;964b   RETURN
	defb 000h
l15670_fin:
l15680:	defw l15680_fin,15680		;964d   15680
	defb 053h,058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,029h,0f2h,012h,03ah	;9651   SX=INT(RND(1)*3)-1:
	defb 053h,059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,029h,0f2h,012h,03ah	;9662   SY=INT(RND(1)*3)-1:
	defb 089h,00eh,02ch,03dh	;9673   GOTO15660
	defb 000h
l15680_fin:

; Por arriba se sale del mapa: se da por retirado
l15700:	defw l15700_fin,15700		;9678   15700
	defb 08bh,042h,028h,04dh,02ch,017h,029h,0f1h,053h,059h,0f0h,012h,0dah	;967c   IFB(M,6)+SY<1THEN
	defb 045h,042h,0efh,045h,042h,0f1h,012h,03ah	;9689   EB=EB+1:
	defb 045h,04eh,0efh,045h,04eh,0f1h,042h,028h,04dh,02ch,015h,029h,03ah	;9691   EN=EN+B(M,4):
	defb 089h,00eh,086h,03dh	;969e   GOTO15750
	defb 000h
l15700_fin:

; Se mueve y se deja de ver
l15705:	defw l15705_fin,15705		;96a3   15705
	defb 04ch,058h,0efh,042h,028h,04dh,02ch,016h,029h,03ah	;96a7   LX=B(M,5):
	defb 04ch,059h,0efh,042h,028h,04dh,02ch,017h,029h,03ah	;96b1   LY=B(M,6):
	defb 08dh,00eh,084h,0e4h	;96bb   GOSUB58500
	defb 000h
l15705_fin:
l15710:	defw l15710_fin,15710		;96c0   15710
	defb 042h,028h,04dh,02ch,016h,029h,0efh,042h,028h,04dh,02ch,016h,029h,0f1h,053h,058h,03ah	;96c4   B(M,5)=B(M,5)+SX:
	defb 042h,028h,04dh,02ch,017h,029h,0efh,042h,028h,04dh,02ch,017h,029h,0f1h,053h,059h,03ah	;96d5   B(M,6)=B(M,6)+SY:
	defb 042h,028h,04dh,02ch,01ah,029h,0efh,011h	;96e6   B(M,9)=0
	defb 000h
l15710_fin:

; Si llega a su companiero, se junta con el. Pero si iba a por uno de los tuyos, SS es el numero de ese y se compara con el enemigo del mismo numero: cuando es el suyo propio, se junta consigo mismo y desaparece
l15720:	defw l15720_fin,15720		;96ef   15720
	defb 08bh,042h,028h,04dh,02ch,016h,029h,0efh,042h,028h,053h,053h,02ch,016h,029h,0f6h,042h,028h,04dh,02ch,017h,029h,0efh,042h	;96f3   IFB(M,5)=B(SS,5)ANDB(M,6)=B(SS,6)ANDB(SS,4)>0THEN
	defb 028h,053h,053h,02ch,017h,029h,0f6h,042h,028h,053h,053h,02ch,015h,029h,0eeh,011h,0dah	;970b
	defb 042h,028h,053h,053h,02ch,015h,029h,0efh,042h,028h,053h,053h,02ch,015h,029h,0f1h,042h,028h,04dh,02ch,015h,029h,03ah	;971c   B(SS,4)=B(SS,4)+B(M,4):
	defb 089h,00eh,086h,03dh	;9733   GOTO15750
	defb 03ah,0a1h,08eh	;9737   ELSERETURN
	defb 000h
l15720_fin:

; Se borra
l15750:	defw l15750_fin,15750		;973b   15750
	defb 082h,049h,0efh,011h,0d9h,01ah,03ah	;973f   FORI=0TO9:
	defb 042h,028h,04dh,02ch,049h,029h,0efh,011h,03ah	;9746   B(M,I)=0:
	defb 083h,03ah	;974f   NEXT:
	defb 08eh	;9751   RETURN
	defb 000h
l15750_fin:

; Dispara al ultimo de la lista de los que ve a ocho casillas o menos con la linea de tiro libre: las ametralladoras, las primeras
l16000:	defw l16000_fin,16000		;9753   16000
	defb 08bh,042h,028h,04dh,02ch,012h,029h,0f0h,012h,0dah	;9757   IFB(M,1)<1THEN
	defb 042h,028h,04dh,02ch,019h,029h,0efh,013h,03ah	;9761   B(M,8)=2:
	defb 08eh	;976a   RETURN
	defb 000h
l16000_fin:
l16010:	defw l16010_fin,16010		;976c   16010
	defb 04ah,0efh,0f2h,012h,03ah	;9770   J=-1:
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh	;9775   FORI=0TO11
	defb 000h
l16010_fin:
l16020:	defw l16020_fin,16020		;977d   16020
	defb 08bh,041h,028h,049h,02ch,015h,029h,0f0h,012h,0f7h,020h,041h,028h,049h,02ch,01ah,029h,0f0h,0eeh,012h,0dah	;9781   IFA(I,4)<1OR A(I,9)<>1THEN
	defb 00eh,0dah,03eh	;9796   16090
	defb 000h
l16020_fin:
l16030:	defw l16030_fin,16030		;979a   16030
	defb 08bh,0ffh,086h,028h,041h,028h,049h,02ch,016h,029h,0f2h,042h,028h,04dh,02ch,016h,029h,029h,0eeh,019h,0f7h,0ffh,086h,028h	;979e   IFABS(A(I,5)-B(M,5))>8ORABS(A(I,6)-B(M,6))>8THEN
	defb 041h,028h,049h,02ch,017h,029h,0f2h,042h,028h,04dh,02ch,017h,029h,029h,0eeh,019h,0dah	;97b6
	defb 00eh,0dah,03eh	;97c7   16090
	defb 000h
l16030_fin:
l16035:	defw l16035_fin,16035		;97cb   16035
	defb 04ch,052h,0efh,011h,03ah	;97cf   LR=0:
	defb 041h,031h,0efh,042h,028h,04dh,02ch,016h,029h,03ah	;97d4   A1=B(M,5):
	defb 041h,032h,0efh,042h,028h,04dh,02ch,017h,029h,03ah	;97de   A2=B(M,6):
	defb 041h,033h,0efh,041h,028h,049h,02ch,016h,029h,03ah	;97e8   A3=A(I,5):
	defb 041h,034h,0efh,041h,028h,049h,02ch,017h,029h,03ah	;97f2   A4=A(I,6):
	defb 08dh,00eh,0b4h,0c3h,03ah	;97fc   GOSUB50100:
	defb 08bh,04ch,052h,0f0h,0eeh,011h,0dah	;9801   IFLR<>0THEN
	defb 00eh,0dah,03eh	;9808   16090
	defb 000h
l16035_fin:
l16040:	defw l16040_fin,16040		;980c   16040
	defb 04ah,0efh,049h	;9810   J=I
	defb 000h
l16040_fin:
l16090:	defw l16090_fin,16090		;9814   16090
	defb 083h	;9818   NEXT
	defb 000h
l16090_fin:
l16100:	defw l16100_fin,16100		;981a   16100
	defb 08bh,04ah,0f0h,011h,0dah	;981e   IFJ<0THEN
	defb 08eh	;9823   RETURN
	defb 000h
l16100_fin:

; El aviso
l16150:	defw l16150_fin,16150		;9825   16150
	defb 08dh,00eh,038h,0c7h,03ah	;9829   GOSUB51000:
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;982e   PSET(16,148):
	defb 091h,023h,012h,02ch,041h,024h,028h,04ah,029h,03bh,022h,0b6h,0deh,0bah,0b3h,0b9h,0deh,0b7h,0a6h,020h,0b3h,0b9h,0c3h,0b2h	;9837   PRINT#1,A$(J);"カ゛コウケ゛キヲ ウケテイマス!";
	defb 0cfh,0bdh,021h,022h,03bh	;984f
	defb 000h
l16150_fin:
;     : lo estan atacando!

; Aqui se gasta una carga, pero la del que recibe los tiros
l16160:	defw l16160_fin,16160		;9855   16160
	defb 041h,028h,04ah,02ch,012h,029h,0efh,041h,028h,04ah,02ch,012h,029h,0f2h,012h	;9859   A(J,1)=A(J,1)-1
	defb 000h
l16160_fin:

; Cuatro tiros por hombre, doce con ametralladora, la mitad si el blanco esta clavado. Cada tiro acierta 16 de cada 100 veces, y suena un pitido por tiro. El terreno no protege
l16200:	defw l16200_fin,16200		;9869   16200
	defb 045h,050h,0efh,042h,028h,04dh,02ch,015h,029h,0f3h,015h,03ah	;986d   EP=B(M,4)*4:
	defb 08bh,0ffh,081h,028h,042h,024h,028h,04dh,029h,02ch,012h,029h,0efh,022h,0b7h,022h,0dah	;9879   IFLEFT$(B$(M),1)="キ"THEN
	defb 045h,050h,0efh,045h,050h,0f3h,014h	;988a   EP=EP*3
	defb 000h
l16200_fin:
l16210:	defw l16210_fin,16210		;9892   16210
	defb 08bh,041h,028h,04ah,02ch,013h,029h,0f0h,0eeh,011h,0dah	;9896   IFA(J,2)<>0THEN
	defb 045h,050h,0efh,045h,050h,0f4h,013h	;98a1   EP=EP/2
	defb 000h
l16210_fin:
l16220:	defw l16220_fin,16220		;98a9   16220
	defb 044h,057h,0efh,011h,03ah	;98ad   DW=0:
	defb 082h,04bh,0efh,012h,0d9h,045h,050h	;98b2   FORK=1TOEP
	defb 000h
l16220_fin:
l16225:	defw l16225_fin,16225		;98ba   16225
	defb 0c0h	;98be   BEEP
	defb 000h
l16225_fin:
l16230:	defw l16230_fin,16230		;98c0   16230
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,084h,000h,000h,0dah	;98c4   IFRND(1)>.84THEN
	defb 044h,057h,0efh,044h,057h,0f1h,012h	;98d1   DW=DW+1
	defb 000h
l16230_fin:
l16240:	defw l16240_fin,16240		;98d9   16240
	defb 083h	;98dd   NEXT
	defb 000h
l16240_fin:

; Las bajas. El que las tiene queda clavado
l16250:	defw l16250_fin,16250		;98df   16250
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;98e3   PSET(16,172):
	defb 08bh,044h,057h,0efh,011h,0dah	;98ec   IFDW=0THEN
	defb 091h,023h,012h,02ch,022h,0cbh,0b6h,0deh,0b2h,020h,0c5h,0bch,021h,022h,03bh,03ah	;98f2   PRINT#1,"ヒカ゛イ ナシ!";:
	defb 08dh,00eh,014h,0cdh,03ah	;9902   GOSUB52500:
	defb 08dh,00eh,038h,0c7h,03ah	;9907   GOSUB51000:
	defb 08eh	;990c   RETURN
	defb 000h
l16250_fin:
;     Sin bajas!
l16260:	defw l16260_fin,16260		;990e   16260
	defb 08bh,044h,057h,0eeh,0efh,041h,028h,04ah,02ch,015h,029h,0dah	;9912   IFDW>=A(J,4)THEN
	defb 044h,057h,0efh,041h,028h,04ah,02ch,015h,029h,03ah	;991e   DW=A(J,4):
	defb 091h,023h,012h,02ch,022h,0beh,0deh,0ddh,0d2h,0c2h,021h,022h,03bh,03ah	;9928   PRINT#1,"セ゛ンメツ!";:
	defb 08dh,00eh,014h,0cdh,03ah	;9936   GOSUB52500:
	defb 049h,034h,0efh,04ah,03ah	;993b   I4=J:
	defb 08dh,00eh,02ch,0c9h,03ah	;9940   GOSUB51500:
	defb 08dh,00eh,038h,0c7h,03ah	;9945   GOSUB51000:
	defb 08eh	;994a   RETURN
	defb 000h
l16260_fin:
;     Aniquilado!
l16270:	defw l16270_fin,16270		;994c   16270
	defb 091h,023h,012h,02ch,044h,057h,03bh,022h,0d2h,0b2h,020h,0cbh,0b6h,0deh,0b2h,021h,022h,03bh,03ah	;9950   PRINT#1,DW;"メイ ヒカ゛イ!";:
	defb 08dh,00eh,014h,0cdh,03ah	;9963   GOSUB52500:
	defb 047h,031h,0efh,044h,057h,03ah	;9968   G1=DW:
	defb 047h,047h,0efh,04ah,03ah	;996e   GG=J:
	defb 08dh,00eh,0c4h,0eah,03ah	;9973   GOSUB60100:
	defb 08dh,00eh,038h,0c7h,03ah	;9978   GOSUB51000:
	defb 08eh	;997d   RETURN
	defb 000h
l16270_fin:
;     bajas

; No llega nadie
l18900:	defw l18900_fin,18900		;997f   18900   (no se llega nunca)
	defb 042h,028h,04dh,02ch,019h,029h,0efh,013h,03ah	;9983   B(M,8)=2:
	defb 08eh	;998c   RETURN
	defb 000h
l18900_fin:

; BUSCAR. El mapa va por recuadros de tres por tres casillas, 12 por 12
l20000:	defw l20000_fin,20000		;998e   20000
	defb 08dh,00eh,038h,0c7h	;9992   GOSUB51000
	defb 000h
l20000_fin:
l20010:	defw l20010_fin,20010		;9997   20010
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;999b   PSET(16,140):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,020h,023h,023h,0b0h,023h,023h,022h	;99a4   PRINT#1,USING"&         & ##ー##";A$(M),A(M,5),A(M,6)
	defb 03bh,041h,024h,028h,04dh,029h,02ch,041h,028h,04dh,02ch,016h,029h,02ch,041h,028h,04dh,02ch,017h,029h	;99bc
	defb 000h
l20010_fin:
l20020:	defw l20020_fin,20020		;99d1   20020
	defb 046h,058h,0efh,028h,041h,028h,04dh,02ch,016h,029h,0f1h,013h,029h,0fch,014h,03ah	;99d5   FX=(A(M,5)+2)\3:
	defb 046h,059h,0efh,028h,041h,028h,04dh,02ch,017h,029h,0f1h,013h,029h,0fch,014h,03ah	;99e5   FY=(A(M,6)+2)\3:
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;99f5   PSET(16,148):
	defb 091h,023h,012h,02ch,0e4h,022h,0d2h,0b6h,0deh,0bdh,0b8h,0aah,0b1h,04eh,06fh,020h,023h,023h,0b0h,023h,023h,022h,03bh,046h	;99fe   PRINT#1,USING"メカ゛スクェアNo ##ー##";FX,FY
	defb 058h,02ch,046h,059h	;9a16
	defb 000h
l20020_fin:
;     Recuadro n. ##-##
l20030:	defw l20030_fin,20030		;9a1b   20030
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;9a1f   PSET(16,156):
	defb 091h,023h,012h,02ch,022h,0b6h,0b0h,0bfh,0d9h,0a5h,0b7h,0b0h,020h,0c3h,0deh,0b7h,0b2h,0dbh,0b2h,020h,0b6h,0b0h,0bfh,0d9h	;9a28   PRINT#1,"カーソル・キー テ゛キイロイ カーソルヲ";:
	defb 0a6h,022h,03bh,03ah	;9a40
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;9a44   PSET(16,164):
	defb 091h,023h,012h,02ch,022h,0b3h,0bah,0deh,0b6h,0bch,0c3h,020h,052h,065h,074h,020h,04bh,065h,079h,022h,03bh	;9a4d   PRINT#1,"ウコ゛カシテ Ret Key";
	defb 000h
l20030_fin:
;     Mueve el cursor amarillo con los cursores
;     y pulsa RETURN

; Un marco amarillo que se mueve con los cursores, a dos recuadros como mucho
l20100:	defw l20100_fin,20100		;9a63   20100
	defb 050h,058h,0efh,046h,058h,03ah	;9a67   PX=FX:
	defb 050h,059h,0efh,046h,059h,03ah	;9a6d   PY=FY:
	defb 04eh,058h,0efh,046h,058h,03ah	;9a73   NX=FX:
	defb 04eh,059h,0efh,046h,059h,03ah	;9a79   NY=FY:
	defb 089h,00eh,0c0h,04eh	;9a7f   GOTO20160
	defb 000h
l20100_fin:
l20110:	defw l20110_fin,20110		;9a84   20110
	defb 08dh,00eh,050h,0c3h,03ah	;9a88   GOSUB50000:
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah	;9a8d   IFI$=CHR$(13)THEN
	defb 00eh,01ah,04fh	;9a98   20250
	defb 000h
l20110_fin:
l20120:	defw l20120_fin,20120		;9a9c   20120
	defb 08bh,049h,024h,0f0h,0ffh,096h,028h,00fh,01ch,029h,0f7h,049h,024h,0eeh,0ffh,096h,028h,00fh,01fh,029h,0dah	;9aa0   IFI$<CHR$(28)ORI$>CHR$(31)THEN
	defb 00eh,08eh,04eh	;9ab5   20110
	defb 000h
l20120_fin:
l20130:	defw l20130_fin,20130		;9ab9   20130
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01ch,029h,0dah	;9abd   IFI$=CHR$(28)THEN
	defb 046h,058h,0efh,046h,058h,0f1h,012h	;9ac8   FX=FX+1
	defb 000h
l20130_fin:
l20132:	defw l20132_fin,20132		;9ad0   20132
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01dh,029h,0dah	;9ad4   IFI$=CHR$(29)THEN
	defb 046h,058h,0efh,046h,058h,0f2h,012h	;9adf   FX=FX-1
	defb 000h
l20132_fin:
l20134:	defw l20134_fin,20134		;9ae7   20134
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01eh,029h,0dah	;9aeb   IFI$=CHR$(30)THEN
	defb 046h,059h,0efh,046h,059h,0f2h,012h	;9af6   FY=FY-1
	defb 000h
l20134_fin:
l20136:	defw l20136_fin,20136		;9afe   20136
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01fh,029h,0dah	;9b02   IFI$=CHR$(31)THEN
	defb 046h,059h,0efh,046h,059h,0f1h,012h	;9b0d   FY=FY+1
	defb 000h
l20136_fin:
l20140:	defw l20140_fin,20140		;9b15   20140
	defb 08bh,046h,058h,0eeh,04eh,058h,0f1h,013h,0dah	;9b19   IFFX>NX+2THEN
	defb 046h,058h,0efh,04eh,058h,0f1h,013h	;9b22   FX=NX+2
	defb 000h
l20140_fin:
l20142:	defw l20142_fin,20142		;9b2a   20142
	defb 08bh,046h,059h,0eeh,04eh,059h,0f1h,013h,0dah	;9b2e   IFFY>NY+2THEN
	defb 046h,059h,0efh,04eh,059h,0f1h,013h	;9b37   FY=NY+2
	defb 000h
l20142_fin:
l20144:	defw l20144_fin,20144		;9b3f   20144
	defb 08bh,046h,058h,0f0h,04eh,058h,0f2h,013h,0dah	;9b43   IFFX<NX-2THEN
	defb 046h,058h,0efh,04eh,058h,0f2h,013h	;9b4c   FX=NX-2
	defb 000h
l20144_fin:
l20146:	defw l20146_fin,20146		;9b54   20146
	defb 08bh,046h,059h,0f0h,04eh,059h,0f2h,013h,0dah	;9b58   IFFY<NY-2THEN
	defb 046h,059h,0efh,04eh,059h,0f2h,013h	;9b61   FY=NY-2
	defb 000h
l20146_fin:
l20150:	defw l20150_fin,20150		;9b69   20150
	defb 08bh,046h,058h,0f0h,012h,0dah	;9b6d   IFFX<1THEN
	defb 046h,058h,0efh,012h	;9b73   FX=1
	defb 000h
l20150_fin:
l20152:	defw l20152_fin,20152		;9b78   20152
	defb 08bh,046h,059h,0f0h,012h,0dah	;9b7c   IFFY<1THEN
	defb 046h,059h,0efh,012h	;9b82   FY=1
	defb 000h
l20152_fin:
l20154:	defw l20154_fin,20154		;9b87   20154
	defb 08bh,046h,058h,0eeh,00fh,00ch,0dah	;9b8b   IFFX>12THEN
	defb 046h,058h,0efh,00fh,00ch	;9b92   FX=12
	defb 000h
l20154_fin:
l20156:	defw l20156_fin,20156		;9b98   20156
	defb 08bh,046h,059h,0eeh,00fh,00ch,0dah	;9b9c   IFFY>12THEN
	defb 046h,059h,0efh,00fh,00ch	;9ba3   FY=12
	defb 000h
l20156_fin:
l20160:	defw l20160_fin,20160		;9ba9   20160
	defb 0afh,028h,01ch,048h,001h,0f1h,028h,050h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,050h,059h,0f2h,012h,029h,0f3h,018h	;9bad   LINE(328+(PX-1)*10,(PY-1)*7)-(338+(PX-1)*10,7+(PY-1)*7),4,B
	defb 029h,0f2h,028h,01ch,052h,001h,0f1h,028h,050h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,018h,0f1h,028h,050h,059h,0f2h,012h	;9bc5
	defb 029h,0f3h,018h,029h,02ch,015h,02ch,042h	;9bdd
	defb 000h
l20160_fin:
l20170:	defw l20170_fin,20170		;9be6   20170
	defb 0afh,028h,01ch,048h,001h,0f1h,028h,048h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,048h,059h,0f2h,012h,029h,0f3h,018h	;9bea   LINE(328+(HX-1)*10,(HY-1)*7)-(358+(HX-1)*10,21+(HY-1)*7),15,B
	defb 029h,0f2h,028h,01ch,066h,001h,0f1h,028h,048h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,00fh,015h,0f1h,028h,048h,059h,0f2h	;9c02
	defb 012h,029h,0f3h,018h,029h,02ch,00fh,00fh,02ch,042h	;9c1a
	defb 000h
l20170_fin:
l20180:	defw l20180_fin,20180		;9c25   20180
	defb 0afh,028h,01ch,048h,001h,0f1h,028h,046h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,046h,059h,0f2h,012h,029h,0f3h,018h	;9c29   LINE(328+(FX-1)*10,(FY-1)*7)-(338+(FX-1)*10,7+(FY-1)*7),10,B
	defb 029h,0f2h,028h,01ch,052h,001h,0f1h,028h,046h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,018h,0f1h,028h,046h,059h,0f2h,012h	;9c41
	defb 029h,0f3h,018h,029h,02ch,00fh,00ah,02ch,042h	;9c59
	defb 000h
l20180_fin:
l20190:	defw l20190_fin,20190		;9c63   20190
	defb 050h,058h,0efh,046h,058h,03ah	;9c67   PX=FX:
	defb 050h,059h,0efh,046h,059h,03ah	;9c6d   PY=FY:
	defb 089h,00eh,08eh,04eh	;9c73   GOTO20110
	defb 000h
l20190_fin:

; RETURN: ahi
l20250:	defw l20250_fin,20250		;9c78   20250
	defb 0afh,028h,01ch,048h,001h,0f1h,028h,046h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,046h,059h,0f2h,012h,029h,0f3h,018h	;9c7c   LINE(328+(FX-1)*10,(FY-1)*7)-(338+(FX-1)*10,7+(FY-1)*7),4,B
	defb 029h,0f2h,028h,01ch,052h,001h,0f1h,028h,046h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,018h,0f1h,028h,046h,059h,0f2h,012h	;9c94
	defb 029h,0f3h,018h,029h,02ch,015h,02ch,042h	;9cac
	defb 000h
l20250_fin:
l20260:	defw l20260_fin,20260		;9cb5   20260
	defb 0afh,028h,01ch,048h,001h,0f1h,028h,048h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,048h,059h,0f2h,012h,029h,0f3h,018h	;9cb9   LINE(328+(HX-1)*10,(HY-1)*7)-(358+(HX-1)*10,21+(HY-1)*7),15,B
	defb 029h,0f2h,028h,01ch,066h,001h,0f1h,028h,048h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,00fh,015h,0f1h,028h,048h,059h,0f2h	;9cd1
	defb 012h,029h,0f3h,018h,029h,02ch,00fh,00fh,02ch,042h	;9ce9
	defb 000h
l20260_fin:

; Los enemigos de ese recuadro
l20300:	defw l20300_fin,20300		;9cf4   20300
	defb 046h,032h,0efh,011h,03ah	;9cf8   F2=0:
	defb 082h,049h,0efh,011h,0d9h,046h,04dh,03ah	;9cfd   FORI=0TOFM:
	defb 045h,028h,049h,029h,0efh,011h	;9d05   E(I)=0
	defb 000h
l20300_fin:
l20310:	defw l20310_fin,20310		;9d0c   20310
	defb 08bh,042h,028h,049h,02ch,015h,029h,0f0h,012h,0dah	;9d10   IFB(I,4)<1THEN
	defb 00eh,00ah,050h	;9d1a   20490
	defb 000h
l20310_fin:
l20320:	defw l20320_fin,20320		;9d1e   20320
	defb 08bh,028h,042h,028h,049h,02ch,016h,029h,0f1h,013h,029h,0fch,014h,0f0h,0eeh,046h,058h,020h,0f7h,028h,042h,028h,049h,02ch	;9d22   IF(B(I,5)+2)\3<>FX OR(B(I,6)+2)\3<>FY THEN
	defb 017h,029h,0f1h,013h,029h,0fch,014h,0f0h,0eeh,046h,059h,020h,0dah	;9d3a
	defb 00eh,00ah,050h	;9d47   20490
	defb 000h
l20320_fin:

; Al que ya se habia visto basta con tenerlo a tiro
l20325:	defw l20325_fin,20325		;9d4b   20325
	defb 08bh,042h,028h,049h,02ch,01ah,029h,0efh,012h,0dah	;9d4f   IFB(I,9)=1THEN
	defb 00eh,07eh,04fh	;9d59   20350
	defb 000h
l20325_fin:

; En bosque, en edificio o clavado se escapa el 40 por ciento
l20330:	defw l20330_fin,20330		;9d5d   20330
	defb 047h,047h,0efh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,042h,028h,049h,02ch,017h,029h,0f2h,012h,029h,0f3h,00fh,024h,0f1h	;9d61   GG=VPEEK(&HF000+(B(I,6)-1)*36+B(I,5)-1):
	defb 042h,028h,049h,02ch,016h,029h,0f2h,012h,029h,03ah	;9d79
	defb 08bh,028h,047h,047h,0efh,013h,0f7h,047h,047h,0efh,016h,0f7h,042h,028h,049h,02ch,013h,029h,0f0h,0eeh,011h,029h,0f6h,0ffh	;9d83   IF(GG=2ORGG=5ORB(I,2)<>0)ANDRND(1)>.6THEN
	defb 088h,028h,012h,029h,0eeh,01dh,040h,060h,000h,000h,0dah	;9d9b
	defb 00eh,00ah,050h	;9da6   20490
	defb 000h
l20330_fin:

; Y otro 17,5 por ciento, siempre
l20335:	defw l20335_fin,20335		;9daa   20335
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,01dh,040h,017h,050h,000h,0dah	;9dae   IFRND(1)<.175THEN
	defb 00eh,00ah,050h	;9dbb   20490
	defb 000h
l20335_fin:

; Y otro 20 si no esta avanzando
l20340:	defw l20340_fin,20340		;9dbf   20340
	defb 08bh,042h,028h,049h,02ch,014h,029h,0f0h,0eeh,014h,0f6h,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,080h,000h,000h,0dah	;9dc3   IFB(I,3)<>3ANDRND(1)>.8THEN
	defb 00eh,00ah,050h	;9dda   20490
	defb 000h
l20340_fin:

; Y si algo tapa la linea de tiro
l20350:	defw l20350_fin,20350		;9dde   20350
	defb 04ch,052h,0efh,011h,03ah	;9de2   LR=0:
	defb 041h,031h,0efh,041h,028h,04dh,02ch,016h,029h,03ah	;9de7   A1=A(M,5):
	defb 041h,032h,0efh,041h,028h,04dh,02ch,017h,029h,03ah	;9df1   A2=A(M,6):
	defb 041h,033h,0efh,042h,028h,049h,02ch,016h,029h,03ah	;9dfb   A3=B(I,5):
	defb 041h,034h,0efh,042h,028h,049h,02ch,017h,029h,03ah	;9e05   A4=B(I,6):
	defb 08dh,00eh,0b4h,0c3h,03ah	;9e0f   GOSUB50100:
	defb 08bh,04ch,052h,0f0h,0eeh,011h,0dah	;9e14   IFLR<>0THEN
	defb 00eh,00ah,050h	;9e1b   20490
	defb 000h
l20350_fin:

; Visto: su casilla se dice y se pinta. FZ se queda con el ultimo
l20360:	defw l20360_fin,20360		;9e1f   20360
	defb 047h,047h,0efh,049h,03ah	;9e23   GG=I:
	defb 08dh,00eh,0f0h,0ebh,03ah	;9e28   GOSUB60400:
	defb 046h,032h,0efh,046h,032h,0f1h,012h,03ah	;9e2d   F2=F2+1:
	defb 046h,05ah,0efh,049h	;9e35   FZ=I
	defb 000h
l20360_fin:
l20370:	defw l20370_fin,20370		;9e3a   20370
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;9e3e   PSET(16,164):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,0b0h,023h,023h,020h,0c6h,0c3h,0b7h,0cch,0deh,0c0h,0b2h,020h,021h,020h,022h,03bh	;9e47   PRINT#1,USING"##ー## ニテキフ゛タイ ! ";B(I,5),B(I,6)
	defb 042h,028h,049h,02ch,016h,029h,02ch,042h,028h,049h,02ch,017h,029h	;9e5f
	defb 000h
l20370_fin:
;     Peloton enemigo en ##-##!
l20380:	defw l20380_fin,20380		;9e6d   20380
	defb 0c0h,03ah	;9e71   BEEP:
	defb 08dh,00eh,014h,0cdh,03ah	;9e73   GOSUB52500:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;9e78   PSET(16,164):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,01ch,029h,03bh	;9e81   PRINT#1,SPACE$(28);
	defb 000h
l20380_fin:
l20490:	defw l20490_fin,20490		;9e8d   20490
	defb 083h	;9e91   NEXT
	defb 000h
l20490_fin:
l20500:	defw l20500_fin,20500		;9e93   20500
	defb 08bh,046h,032h,0efh,011h,0dah	;9e97   IFF2=0THEN
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;9e9d   PSET(16,164):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,020h,0cah,0afh,0b9h,0ddh,020h,0c3h,0deh,0b7h,0bdh,0deh,020h,020h,020h,021h,022h,03bh	;9ea6   PRINT#1,"テキ ハッケン テ゛キス゛   !";:
	defb 03ah	;9ebe
	defb 08dh,00eh,014h,0cdh	;9ebf   GOSUB52500
	defb 000h
l20500_fin:
;     No se ha encontrado al enemigo

; Listo
l20910:	defw l20910_fin,20910		;9ec4   20910
	defb 08dh,00eh,038h,0c7h,03ah	;9ec8   GOSUB51000:
	defb 08eh	;9ecd   RETURN
	defb 000h
l20910_fin:

; MOVERSE, con los numeros del teclado como una rosa de los vientos
l25000:	defw l25000_fin,25000		;9ecf   25000
	defb 08dh,00eh,038h,0c7h	;9ed3   GOSUB51000
	defb 000h
l25000_fin:
l25010:	defw l25010_fin,25010		;9ed8   25010
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;9edc   PSET(16,140):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,020h,023h,023h,0b0h,023h,023h,022h	;9ee5   PRINT#1,USING"&         & ##ー##";A$(M),A(M,5),A(M,6):
	defb 03bh,041h,024h,028h,04dh,029h,02ch,041h,028h,04dh,02ch,016h,029h,02ch,041h,028h,04dh,02ch,017h,029h,03ah	;9efd
	defb 058h,058h,0efh,041h,028h,04dh,02ch,016h,029h,03ah	;9f12   XX=A(M,5):
	defb 059h,059h,0efh,041h,028h,04dh,02ch,017h,029h	;9f1c   YY=A(M,6)
	defb 000h
l25010_fin:
l25020:	defw l25020_fin,25020		;9f26   25020
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;9f2a   PSET(16,148):
	defb 091h,023h,012h,02ch,022h,0c4h,0deh,0bah,020h,0cdh,020h,0b2h,0c4h,0deh,0b3h,020h,03fh,022h,03bh	;9f33   PRINT#1,"ト゛コ ヘ イト゛ウ ?";
	defb 000h
l25020_fin:
;     Hacia donde?
l25030:	defw l25030_fin,25030		;9f47   25030
	defb 0c2h,028h,00fh,018h,02ch,00fh,09ch,029h,03ah	;9f4b   PSET(24,156):
	defb 091h,023h,012h,02ch,022h,037h,020h,038h,020h,039h,022h,03bh	;9f54   PRINT#1,"7 8 9";
	defb 000h
l25030_fin:
l25040:	defw l25040_fin,25040		;9f61   25040
	defb 0c2h,028h,00fh,018h,02ch,00fh,0a4h,029h,03ah	;9f65   PSET(24,164):
	defb 091h,023h,012h,02ch,022h,034h,020h,02bh,020h,036h,022h,03bh	;9f6e   PRINT#1,"4 + 6";
	defb 000h
l25040_fin:
l25050:	defw l25050_fin,25050		;9f7b   25050
	defb 0c2h,028h,00fh,018h,02ch,00fh,0ach,029h,03ah	;9f7f   PSET(24,172):
	defb 091h,023h,012h,02ch,022h,031h,020h,032h,020h,033h,022h,03bh	;9f88   PRINT#1,"1 2 3";
	defb 000h
l25050_fin:
l25060:	defw l25060_fin,25060		;9f95   25060
	defb 053h,058h,0efh,011h,03ah	;9f99   SX=0:
	defb 053h,059h,0efh,011h	;9f9e   SY=0
	defb 000h
l25060_fin:

; La tecla, a pasos en X y en Y
l25100:	defw l25100_fin,25100		;9fa3   25100
	defb 08dh,00eh,050h,0c3h	;9fa7   GOSUB50000
	defb 000h
l25100_fin:
l25110:	defw l25110_fin,25110		;9fac   25110
	defb 08bh,049h,024h,0f0h,022h,031h,022h,0f7h,049h,024h,0eeh,022h,039h,022h,0f7h,049h,024h,0efh,022h,035h,022h,0dah	;9fb0   IFI$<"1"ORI$>"9"ORI$="5"THEN
	defb 00eh,00ch,062h	;9fc6   25100
	defb 000h
l25110_fin:
l25120:	defw l25120_fin,25120		;9fca   25120
	defb 04ah,0efh,0ffh,094h,028h,049h,024h,029h	;9fce   J=VAL(I$)
	defb 000h
l25120_fin:
l25130:	defw l25130_fin,25130		;9fd7   25130
	defb 08bh,04ah,020h,0fbh,014h,0efh,011h,0dah	;9fdb   IFJ MOD3=0THEN
	defb 053h,058h,0efh,053h,058h,0f1h,012h	;9fe3   SX=SX+1
	defb 000h
l25130_fin:
l25140:	defw l25140_fin,25140		;9feb   25140
	defb 08bh,04ah,020h,0fbh,014h,0efh,012h,0dah	;9fef   IFJ MOD3=1THEN
	defb 053h,058h,0efh,053h,058h,0f2h,012h	;9ff7   SX=SX-1
	defb 000h
l25140_fin:
l25150:	defw l25150_fin,25150		;9fff   25150
	defb 08bh,04ah,0eeh,017h,0dah	;a003   IFJ>6THEN
	defb 053h,059h,0efh,053h,059h,0f2h,012h	;a008   SY=SY-1
	defb 000h
l25150_fin:
l25160:	defw l25160_fin,25160		;a010   25160
	defb 08bh,04ah,0f0h,015h,0dah	;a014   IFJ<4THEN
	defb 053h,059h,0efh,053h,059h,0f1h,012h	;a019   SY=SY+1
	defb 000h
l25160_fin:

; No se sale del mapa... salvo por abajo
l25200:	defw l25200_fin,25200		;a021   25200
	defb 08bh,041h,028h,04dh,02ch,016h,029h,0f1h,053h,058h,0eeh,00fh,024h,0dah	;a025   IFA(M,5)+SX>36THEN
	defb 0c0h,03ah	;a033   BEEP:
	defb 089h,00eh,0e4h,061h	;a035   GOTO25060
	defb 000h
l25200_fin:
l25210:	defw l25210_fin,25210		;a03a   25210
	defb 08bh,041h,028h,04dh,02ch,017h,029h,0f1h,053h,059h,0eeh,00fh,024h,0dah	;a03e   IFA(M,6)+SY>36THEN
	defb 0c0h,03ah	;a04c   BEEP:
	defb 089h,00eh,090h,065h	;a04e   GOTO26000
	defb 000h
l25210_fin:
l25220:	defw l25220_fin,25220		;a053   25220
	defb 08bh,041h,028h,04dh,02ch,017h,029h,0f1h,053h,059h,0f0h,012h,0dah	;a057   IFA(M,6)+SY<1THEN
	defb 0c0h,03ah	;a064   BEEP:
	defb 089h,00eh,0e4h,061h	;a066   GOTO25060
	defb 000h
l25220_fin:
l25230:	defw l25230_fin,25230		;a06b   25230
	defb 08bh,041h,028h,04dh,02ch,016h,029h,0f1h,053h,058h,0f0h,012h,0dah	;a06f   IFA(M,5)+SX<1THEN
	defb 0c0h,03ah	;a07c   BEEP:
	defb 089h,00eh,0e4h,061h	;a07e   GOTO25060
	defb 000h
l25230_fin:

; Ni se entra en el rio
l25250:	defw l25250_fin,25250		;a083   25250
	defb 08bh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,053h,059h,0f1h,041h,028h,04dh,02ch,017h,029h,0f2h,012h,029h,0f3h,00fh,024h	;a087   IFVPEEK(&HF000+(SY+A(M,6)-1)*36+SX+A(M,5)-1)=3THEN
	defb 0f1h,053h,058h,0f1h,041h,028h,04dh,02ch,016h,029h,0f2h,012h,029h,0efh,014h,0dah	;a09f
	defb 0c0h,03ah	;a0af   BEEP:
	defb 089h,00eh,0e4h,061h	;a0b1   GOTO25060
	defb 000h
l25250_fin:

; Se mueve; al moverse, el enemigo deja de verlo
l25260:	defw l25260_fin,25260		;a0b6   25260
	defb 047h,047h,0efh,04dh,03ah	;a0ba   GG=M:
	defb 08dh,00eh,0f6h,0eah	;a0bf   GOSUB60150
	defb 000h
l25260_fin:
l25300:	defw l25300_fin,25300		;a0c4   25300
	defb 041h,028h,04dh,02ch,016h,029h,0efh,041h,028h,04dh,02ch,016h,029h,0f1h,053h,058h,03ah	;a0c8   A(M,5)=A(M,5)+SX:
	defb 041h,028h,04dh,02ch,017h,029h,0efh,041h,028h,04dh,02ch,017h,029h,0f1h,053h,059h,03ah	;a0d9   A(M,6)=A(M,6)+SY:
	defb 041h,028h,04dh,02ch,01ah,029h,0efh,011h,03ah	;a0ea   A(M,9)=0:
	defb 041h,028h,04dh,02ch,018h,029h,0efh,011h	;a0f3   A(M,7)=0
	defb 000h
l25300_fin:
l25310:	defw l25310_fin,25310		;a0fc   25310
	defb 08dh,00eh,00ch,0dfh,03ah	;a100   GOSUB57100:
	defb 08dh,00eh,038h,0c7h	;a105   GOSUB51000
	defb 000h
l25310_fin:
l25320:	defw l25320_fin,25320		;a10a   25320
	defb 08bh,04dh,050h,0f0h,012h,0dah	;a10e   IFMP<1THEN
	defb 08eh	;a114   RETURN
	defb 000h
l25320_fin:

; Se repinta
l25400:	defw l25400_fin,25400		;a116   25400
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;a11a   PSET(16,140):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,020h,023h,023h,0b0h,023h,023h,022h	;a123   PRINT#1,USING"&         & ##ー##";A$(M),A(M,5),A(M,6)
	defb 03bh,041h,024h,028h,04dh,029h,02ch,041h,028h,04dh,02ch,016h,029h,02ch,041h,028h,04dh,02ch,017h,029h	;a13b
	defb 000h
l25400_fin:
l25410:	defw l25410_fin,25410		;a150   25410
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;a154   PSET(16,148):
	defb 091h,023h,012h,02ch,022h,0cdh,0b2h,0c4h,0deh,0b3h,020h,0bch,0cfh,0bdh,021h,022h,03bh	;a15d   PRINT#1,"ヘイト゛ウ シマス!";
	defb 000h
l25410_fin:
;     : alla va
l25415:	defw l25415_fin,25415		;a16f   25415
	defb 047h,047h,0efh,04dh,03ah	;a173   GG=M:
	defb 08dh,00eh,060h,0eah,03ah	;a178   GOSUB60000:
	defb 044h,055h,0efh,04dh,03ah	;a17d   DU=M:
	defb 08dh,00eh,008h,0e8h	;a182   GOSUB59400
	defb 000h
l25415_fin:

; El cuartel enemigo: victoria. Aqui pone MT = 0 y no MP = 0, y hay que gastar los puntos que queden
l25417:	defw l25417_fin,25417		;a187   25417
	defb 08bh,041h,028h,04dh,02ch,016h,029h,0efh,04dh,058h,020h,0f6h,041h,028h,04dh,02ch,017h,029h,0efh,04dh,059h,020h,0dah	;a18b   IFA(M,5)=MX ANDA(M,6)=MY THEN
	defb 0c0h,03ah	;a1a2   BEEP:
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;a1a4   PSET(16,156):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,0bch,0dah,0b2h,0cch,0deh,020h,0beh,0ddh,0b7h,0aeh,021h,022h,03bh,03ah	;a1ad   PRINT#1,"テキシレイフ゛ センキョ!";:
	defb 08dh,00eh,014h,0cdh,03ah	;a1c2   GOSUB52500:
	defb 08dh,00eh,038h,0c7h,03ah	;a1c7   GOSUB51000:
	defb 04dh,054h,0efh,011h,03ah	;a1cc   MT=0:
	defb 054h,050h,0efh,011h,03ah	;a1d1   TP=0:
	defb 04dh,046h,0efh,012h,03ah	;a1d6   MF=1:
	defb 08eh	;a1db   RETURN
	defb 000h
l25417_fin:
;     Cuartel enemigo tomado!

; En combate real, las minas
l25418:	defw l25418_fin,25418		;a1dd   25418
	defb 08bh,046h,046h,0efh,011h,0dah	;a1e1   IFFF=0THEN
	defb 08dh,00eh,028h,0ebh,03ah	;a1e7   GOSUB60200:
	defb 08bh,049h,031h,0f0h,0eeh,011h,0dah	;a1ec   IFI1<>0THEN
	defb 08eh	;a1f3   RETURN
	defb 000h
l25418_fin:

; Asalto a la casilla? Cuesta otro punto
l25420:	defw l25420_fin,25420		;a1f5   25420
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;a1f9   PSET(16,156):
	defb 091h,023h,012h,02ch,022h,0b7h,0ddh,0beh,0c2h,0bah,0b3h,0b9h,0deh,0b7h,020h,0bch,0cfh,0bdh,0b6h,03fh,05bh,059h,05dh,06fh	;a202   PRINT#1,"キンセツコウケ゛キ シマスカ?[Y]or[Other]";
	defb 072h,05bh,04fh,074h,068h,065h,072h,05dh,022h,03bh	;a21a
	defb 000h
l25420_fin:
;     Atacas de cerca? [Y] si, otra tecla no
l25430:	defw l25430_fin,25430		;a225   25430
	defb 08dh,00eh,050h,0c3h	;a229   GOSUB50000
	defb 000h
l25430_fin:
l25440:	defw l25440_fin,25440		;a22e   25440
	defb 08bh,049h,024h,0efh,022h,059h,022h,0f7h,049h,024h,0efh,022h,079h,022h,0dah	;a232   IFI$="Y"ORI$="y"THEN
	defb 08dh,00eh,0b8h,088h,03ah	;a241   GOSUB35000:
	defb 04dh,050h,0efh,04dh,050h,0f2h,012h,03ah	;a246   MP=MP-1:
	defb 08dh,00eh,0dch,0e6h	;a24e   GOSUB59100
	defb 000h
l25440_fin:
l25900:	defw l25900_fin,25900		;a253   25900
	defb 08dh,00eh,038h,0c7h,03ah	;a257   GOSUB51000:
	defb 08eh	;a25c   RETURN
	defb 000h
l25900_fin:

; Salir por abajo es retirarse: esos hombres se salvan. Si es el comandante, se acaba la partida
l26000:	defw l26000_fin,26000		;a25e   26000
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b4h,029h,03ah	;a262   PSET(16,180):
	defb 091h,023h,012h,02ch,022h,0beh,0ddh,0beh,0ddh,0d8h,0c0h,0deh,0c2h,03fh,020h,05bh,059h,05dh,06fh,072h,05bh,04eh,05dh,022h	;a26b   PRINT#1,"センセンリタ゛ツ? [Y]or[N]";
	defb 03bh	;a283
	defb 000h
l26000_fin:
;     Te retiras del frente? [Y] si, [N] no
l26010:	defw l26010_fin,26010		;a285   26010
	defb 08dh,00eh,050h,0c3h,03ah	;a289   GOSUB50000:
	defb 08bh,049h,024h,0efh,022h,06eh,022h,0f7h,049h,024h,0efh,022h,04eh,022h,0dah	;a28e   IFI$="n"ORI$="N"THEN
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b4h,029h,03ah	;a29d   PSET(16,180):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,017h,029h,03bh,03ah	;a2a6   PRINT#1,SPACE$(23);:
	defb 089h,00eh,0e4h,061h	;a2b2   GOTO25060
	defb 000h
l26010_fin:
l26020:	defw l26020_fin,26020		;a2b7   26020
	defb 08bh,049h,024h,0efh,022h,079h,022h,0f7h,049h,024h,0efh,022h,059h,022h,0dah	;a2bb   IFI$="y"ORI$="Y"THEN
	defb 00eh,0f4h,065h	;a2ca   26100
	defb 000h
l26020_fin:
l26030:	defw l26030_fin,26030		;a2ce   26030
	defb 089h,00eh,09ah,065h	;a2d2   GOTO26010
	defb 000h
l26030_fin:
l26100:	defw l26100_fin,26100		;a2d7   26100
	defb 042h,042h,0efh,042h,042h,0f1h,012h,03ah	;a2db   BB=BB+1:
	defb 042h,04eh,0efh,042h,04eh,0f1h,041h,028h,04dh,02ch,015h,029h	;a2e3   BN=BN+A(M,4)
	defb 000h
l26100_fin:
l26110:	defw l26110_fin,26110		;a2f0   26110
	defb 049h,034h,0efh,04dh,03ah	;a2f4   I4=M:
	defb 08dh,00eh,090h,0c9h	;a2f9   GOSUB51600
	defb 000h
l26110_fin:
l26120:	defw l26120_fin,26120		;a2fe   26120
	defb 08bh,04dh,0efh,011h,0dah	;a302   IFM=0THEN
	defb 04dh,046h,0efh,013h	;a307   MF=2
	defb 000h
l26120_fin:
l26130:	defw l26130_fin,26130		;a30c   26130
	defb 08eh	;a310   RETURN
	defb 000h
l26130_fin:

; DISPARAR. Si el turno empezo con enemigos en la misma casilla, se lucha a bocajarro con todos los que haya
l30000:	defw l30000_fin,30000		;a312   30000
	defb 08bh,041h,028h,04dh,02ch,018h,029h,0efh,011h,0dah	;a316   IFA(M,7)=0THEN
	defb 00eh,024h,077h	;a320   30500
	defb 000h
l30000_fin:
l30010:	defw l30010_fin,30010		;a324   30010
	defb 04ah,0efh,011h,03ah	;a328   J=0:
	defb 045h,050h,0efh,011h,03ah	;a32c   EP=0:
	defb 082h,049h,0efh,011h,0d9h,046h,04dh,03ah	;a331   FORI=0TOFM:
	defb 045h,028h,049h,029h,0efh,011h	;a339   E(I)=0
	defb 000h
l30010_fin:
l30020:	defw l30020_fin,30020		;a340   30020
	defb 08bh,042h,028h,049h,02ch,015h,029h,0f0h,012h,0f7h,042h,028h,049h,02ch,016h,029h,0f0h,0eeh,041h,028h,04dh,02ch,016h,029h	;a344   IFB(I,4)<1ORB(I,5)<>A(M,5)ORB(I,6)<>A(M,6)THEN
	defb 0f7h,042h,028h,049h,02ch,017h,029h,0f0h,0eeh,041h,028h,04dh,02ch,017h,029h,0dah	;a35c
	defb 00eh,080h,075h	;a36c   30080
	defb 000h
l30020_fin:
l30030:	defw l30030_fin,30030		;a370   30030
	defb 045h,028h,049h,029h,0efh,012h,03ah	;a374   E(I)=1:
	defb 04ah,0efh,012h	;a37b   J=1
	defb 000h
l30030_fin:
l30040:	defw l30040_fin,30040		;a37f   30040
	defb 08bh,042h,028h,049h,02ch,012h,029h,0f0h,012h,0dah	;a383   IFB(I,1)<1THEN
	defb 00eh,080h,075h	;a38d   30080
	defb 000h
l30040_fin:
l30050:	defw l30050_fin,30050		;a391   30050
	defb 08bh,0ffh,081h,028h,042h,024h,028h,049h,029h,02ch,012h,029h,0efh,022h,0b7h,022h,0dah	;a395   IFLEFT$(B$(I),1)="キ"THEN
	defb 08bh,042h,028h,049h,02ch,014h,029h,0efh,015h,0dah	;a3a6   IFB(I,3)=4THEN
	defb 04ch,0efh,042h,028h,049h,02ch,015h,029h,0f3h,00fh,00bh,03ah	;a3b0   L=B(I,4)*11:
	defb 089h,00eh,076h,075h	;a3bc   GOTO30070
	defb 03ah,0a1h,04ch,0efh,042h,028h,049h,02ch,015h,029h,03ah	;a3c0   ELSEL=B(I,4):
	defb 089h,00eh,076h,075h	;a3cb   GOTO30070
	defb 000h
l30050_fin:
l30060:	defw l30060_fin,30060		;a3d0   30060
	defb 08bh,042h,028h,049h,02ch,014h,029h,0efh,015h,0dah	;a3d4   IFB(I,3)=4THEN
	defb 04ch,0efh,042h,028h,049h,02ch,015h,029h,0f3h,015h	;a3de   L=B(I,4)*4
	defb 03ah,0a1h,04ch,0efh,042h,028h,049h,02ch,015h,029h	;a3e8   ELSEL=B(I,4)
	defb 000h
l30060_fin:
l30070:	defw l30070_fin,30070		;a3f3   30070
	defb 08bh,042h,028h,049h,02ch,013h,029h,0f0h,0eeh,011h,0dah	;a3f7   IFB(I,2)<>0THEN
	defb 04ch,0efh,04ch,0f4h,013h	;a402   L=L/2
	defb 000h
l30070_fin:
l30075:	defw l30075_fin,30075		;a408   30075
	defb 045h,050h,0efh,045h,050h,0f1h,04ch	;a40c   EP=EP+L
	defb 000h
l30075_fin:
l30080:	defw l30080_fin,30080		;a414   30080
	defb 083h	;a418   NEXT
	defb 000h
l30080_fin:
l30090:	defw l30090_fin,30090		;a41a   30090
	defb 08bh,04ah,0efh,011h,0dah	;a41e   IFJ=0THEN
	defb 00eh,024h,077h	;a423   30500
	defb 000h
l30090_fin:
l30095:	defw l30095_fin,30095		;a427   30095
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;a42b   PSET(16,140):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,0b0h,023h,023h,022h,03bh,041h,028h,04dh,02ch,016h,029h,02ch,041h,028h,04dh,02ch	;a434   PRINT#1,USING"##ー##";A(M,5),A(M,6)
	defb 017h,029h	;a44c
	defb 000h
l30095_fin:

; Se pueden sumar los propios de esa casilla que tengan orden de disparar. Tampoco aqui se pone BP a cero antes
l30100:	defw l30100_fin,30100		;a44f   30100
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;a453   FORI=0TO11:
	defb 044h,028h,049h,029h,0efh,011h,03ah	;a45b   D(I)=0:
	defb 08bh,049h,0efh,04dh,020h,0dah	;a462   IFI=M THEN
	defb 00eh,0c6h,075h	;a468   30150
	defb 000h
l30100_fin:
l30110:	defw l30110_fin,30110		;a46c   30110
	defb 08bh,041h,028h,049h,02ch,015h,029h,0f0h,012h,0f7h,041h,028h,049h,02ch,016h,029h,0f0h,0eeh,041h,028h,04dh,02ch,016h,029h	;a470   IFA(I,4)<1ORA(I,5)<>A(M,5)ORA(I,6)<>A(M,6)THEN
	defb 0f7h,041h,028h,049h,02ch,017h,029h,0f0h,0eeh,041h,028h,04dh,02ch,017h,029h,0dah	;a488
	defb 00eh,0e4h,075h	;a498   30180
	defb 000h
l30110_fin:
l30120:	defw l30120_fin,30120		;a49c   30120
	defb 08bh,041h,028h,049h,02ch,012h,029h,0f0h,012h,0f7h,041h,028h,049h,02ch,019h,029h,0eeh,012h,0f7h,041h,028h,049h,02ch,014h	;a4a0   IFA(I,1)<1ORA(I,8)>1ORA(I,3)<>4THEN
	defb 029h,0f0h,0eeh,015h,0dah	;a4b8
	defb 00eh,0e4h,075h	;a4bd   30180
	defb 000h
l30120_fin:
l30130:	defw l30130_fin,30130		;a4c1   30130
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;a4c5   PSET(16,148):
	defb 091h,023h,012h,02ch,041h,024h,028h,049h,029h,03bh,022h,0cah,020h,0bbh,0ddh,0b6h,03fh,020h,05bh,059h,05dh,06fh,072h,05bh	;a4ce   PRINT#1,A$(I);"ハ サンカ? [Y]or[N]?";
	defb 04eh,05dh,03fh,022h,03bh	;a4e6
	defb 000h
l30130_fin:
;     : se suma? [Y] si, [N] no
l30135:	defw l30135_fin,30135		;a4ec   30135
	defb 08dh,00eh,050h,0c3h,03ah	;a4f0   GOSUB50000:
	defb 08bh,049h,024h,0efh,022h,04eh,022h,0f7h,049h,024h,0efh,022h,06eh,022h,0dah	;a4f5   IFI$="N"ORI$="n"THEN
	defb 00eh,0dfh,075h	;a504   30175
	defb 000h
l30135_fin:
l30140:	defw l30140_fin,30140		;a508   30140
	defb 08bh,049h,024h,0efh,022h,059h,022h,0f7h,049h,024h,0efh,022h,079h,022h,0dah	;a50c   IFI$="Y"ORI$="y"THEN
	defb 00eh,0c6h,075h	;a51b   30150
	defb 000h
l30140_fin:
l30145:	defw l30145_fin,30145		;a51f   30145
	defb 089h,00eh,0b7h,075h	;a523   GOTO30135
	defb 000h
l30145_fin:
l30150:	defw l30150_fin,30150		;a528   30150
	defb 044h,028h,049h,029h,0efh,012h,03ah	;a52c   D(I)=1:
	defb 08bh,049h,0eeh,01ah,0dah	;a533   IFI>9THEN
	defb 04ch,0efh,041h,028h,049h,02ch,015h,029h,0f3h,00fh,00ah	;a538   L=A(I,4)*10
	defb 03ah,0a1h,04ch,0efh,041h,028h,049h,02ch,015h,029h,0f3h,015h	;a543   ELSEL=A(I,4)*4
	defb 000h
l30150_fin:
l30160:	defw l30160_fin,30160		;a550   30160
	defb 08bh,041h,028h,049h,02ch,013h,029h,0f0h,0eeh,011h,0dah	;a554   IFA(I,2)<>0THEN
	defb 04ch,0efh,04ch,0f4h,013h	;a55f   L=L/2
	defb 000h
l30160_fin:
l30170:	defw l30170_fin,30170		;a565   30170
	defb 042h,050h,0efh,042h,050h,0f1h,04ch,03ah	;a569   BP=BP+L:
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,05ah,05ah,020h,0dah	;a571   IFRND(1)<ZZ THEN
	defb 041h,028h,049h,02ch,01ah,029h,0efh,012h	;a57c   A(I,9)=1
	defb 000h
l30170_fin:
l30175:	defw l30175_fin,30175		;a585   30175
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;a589   PSET(16,148):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,016h,029h,03bh	;a592   PRINT#1,SPACE$(22);
	defb 000h
l30175_fin:
l30180:	defw l30180_fin,30180		;a59e   30180
	defb 083h	;a5a2   NEXT
	defb 000h
l30180_fin:
l30200:	defw l30200_fin,30200		;a5a4   30200
	defb 08dh,00eh,0c8h,0afh,03ah	;a5a8   GOSUB45000:
	defb 08eh	;a5ad   RETURN
	defb 000h
l30200_fin:

; A distancia. El comandante puede tirar una vez; los fusileros, dos; las ametralladoras, tres; y no mas que cargas tengan
l30500:	defw l30500_fin,30500		;a5af   30500
	defb 052h,04fh,0efh,012h,03ah	;a5b3   RO=1:
	defb 08bh,04dh,0eeh,011h,0dah	;a5b8   IFM>0THEN
	defb 052h,04fh,0efh,013h,03ah	;a5bd   RO=2:
	defb 08bh,04dh,0eeh,01ah,0dah	;a5c2   IFM>9THEN
	defb 052h,04fh,0efh,014h	;a5c7   RO=3
	defb 000h
l30500_fin:
l30510:	defw l30510_fin,30510		;a5cc   30510
	defb 08bh,041h,028h,04dh,02ch,012h,029h,0f0h,052h,04fh,020h,0dah	;a5d0   IFA(M,1)<RO THEN
	defb 052h,04fh,0efh,041h,028h,04dh,02ch,012h,029h	;a5dc   RO=A(M,1)
	defb 000h
l30510_fin:

; La lista de los enemigos vistos a ocho casillas o menos, con la linea de tiro libre
l30600:	defw l30600_fin,30600		;a5e6   30600
	defb 04ah,0efh,011h,03ah	;a5ea   J=0:
	defb 082h,049h,0efh,011h,0d9h,046h,04dh,03ah	;a5ee   FORI=0TOFM:
	defb 045h,028h,049h,029h,0efh,011h	;a5f6   E(I)=0
	defb 000h
l30600_fin:
l30610:	defw l30610_fin,30610		;a5fd   30610
	defb 08bh,042h,028h,049h,02ch,015h,029h,0f0h,012h,0f7h,042h,028h,049h,02ch,01ah,029h,0efh,011h,0dah	;a601   IFB(I,4)<1ORB(I,9)=0THEN
	defb 00eh,0e2h,077h	;a614   30690
	defb 000h
l30610_fin:
l30620:	defw l30620_fin,30620		;a618   30620
	defb 08bh,0ffh,086h,028h,042h,028h,049h,02ch,016h,029h,0f2h,041h,028h,04dh,02ch,016h,029h,029h,0eeh,019h,0f7h,0ffh,086h,028h	;a61c   IFABS(B(I,5)-A(M,5))>8ORABS(B(I,6)-A(M,6))>8THEN
	defb 042h,028h,049h,02ch,017h,029h,0f2h,041h,028h,04dh,02ch,017h,029h,029h,0eeh,019h,0dah	;a634
	defb 00eh,0e2h,077h	;a645   30690
	defb 000h
l30620_fin:
l30625:	defw l30625_fin,30625		;a649   30625
	defb 04ch,052h,0efh,011h,03ah	;a64d   LR=0:
	defb 041h,031h,0efh,041h,028h,04dh,02ch,016h,029h,03ah	;a652   A1=A(M,5):
	defb 041h,032h,0efh,041h,028h,04dh,02ch,017h,029h,03ah	;a65c   A2=A(M,6):
	defb 041h,033h,0efh,042h,028h,049h,02ch,016h,029h,03ah	;a666   A3=B(I,5):
	defb 041h,034h,0efh,042h,028h,049h,02ch,017h,029h,03ah	;a670   A4=B(I,6):
	defb 08dh,00eh,0b4h,0c3h,03ah	;a67a   GOSUB50100:
	defb 08bh,04ch,052h,0f0h,0eeh,011h,0dah	;a67f   IFLR<>0THEN
	defb 00eh,0e2h,077h	;a686   30690
	defb 000h
l30625_fin:
l30630:	defw l30630_fin,30630		;a68a   30630
	defb 045h,028h,049h,029h,0efh,012h,03ah	;a68e   E(I)=1:
	defb 04ah,0efh,012h	;a695   J=1
	defb 000h
l30630_fin:
l30690:	defw l30690_fin,30690		;a699   30690
	defb 083h	;a69d   NEXT
	defb 000h
l30690_fin:
l30700:	defw l30700_fin,30700		;a69f   30700
	defb 08dh,00eh,038h,0c7h,03ah	;a6a3   GOSUB51000:
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;a6a8   PSET(16,140):
	defb 091h,023h,012h,02ch,041h,024h,028h,04dh,029h,03bh,03ah	;a6b1   PRINT#1,A$(M);:
	defb 091h,023h,012h,02ch,0e4h,022h,020h,023h,023h,0b0h,023h,023h,022h,03bh,041h,028h,04dh,02ch,016h,029h,02ch,041h,028h,04dh	;a6bc   PRINT#1,USING" ##ー##";A(M,5),A(M,6)
	defb 02ch,017h,029h	;a6d4
	defb 000h
l30700_fin:
l30710:	defw l30710_fin,30710		;a6d8   30710
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;a6dc   PSET(16,148):
	defb 08bh,04ah,0efh,011h,0dah	;a6e5   IFJ=0THEN
	defb 091h,023h,012h,02ch,022h,0bah,0b3h,0b9h,0deh,0b7h,0b6h,0c9h,0b3h,0c5h,020h,0c3h,0b7h,0cah,020h,0cah,0afh,0b9h,0ddh,0c3h	;a6ea   PRINT#1,"コウケ゛キカノウナ テキハ ハッケンテ゛キス゛!";:
	defb 0deh,0b7h,0bdh,0deh,021h,022h,03bh,03ah	;a702
	defb 089h,00eh,050h,078h	;a70a   GOTO30800
	defb 000h
l30710_fin:
;     No hay a la vista ningun enemigo al que tirar
l30720:	defw l30720_fin,30720		;a70f   30720
	defb 050h,058h,0efh,00fh,010h,03ah	;a713   PX=16:
	defb 050h,059h,0efh,00fh,094h,03ah	;a719   PY=148:
	defb 082h,049h,034h,0efh,011h,0d9h,046h,04dh	;a71f   FORI4=0TOFM
	defb 000h
l30720_fin:
l30730:	defw l30730_fin,30730		;a728   30730
	defb 08bh,045h,028h,049h,034h,029h,0efh,011h,0dah	;a72c   IFE(I4)=0THEN
	defb 00eh,046h,078h	;a735   30790
	defb 000h
l30730_fin:
l30740:	defw l30740_fin,30740		;a739   30740
	defb 0c2h,028h,050h,058h,02ch,050h,059h,029h,03ah	;a73d   PSET(PX,PY):
	defb 091h,023h,012h,02ch,0e4h,022h,058h,03dh,023h,023h,020h,059h,03dh,023h,023h,020h,03ah,022h,03bh,042h,028h,049h,034h,02ch	;a746   PRINT#1,USING"X=## Y=## :";B(I4,5),B(I4,6)
	defb 016h,029h,02ch,042h,028h,049h,034h,02ch,017h,029h	;a75e
	defb 000h
l30740_fin:
l30750:	defw l30750_fin,30750		;a769   30750
	defb 050h,058h,0efh,050h,058h,0f1h,00fh,058h,03ah	;a76d   PX=PX+88:
	defb 08bh,050h,058h,0eeh,00fh,0beh,0dah	;a776   IFPX>190THEN
	defb 050h,058h,0efh,00fh,010h,03ah	;a77d   PX=16:
	defb 050h,059h,0efh,050h,059h,0f1h,019h	;a783   PY=PY+8
	defb 000h
l30750_fin:
l30760:	defw l30760_fin,30760		;a78b   30760
	defb 08bh,050h,059h,0eeh,00fh,0a5h,0dah	;a78f   IFPY>165THEN
	defb 049h,034h,0efh,046h,04dh	;a796   I4=FM
	defb 000h
l30760_fin:
l30790:	defw l30790_fin,30790		;a79c   30790
	defb 083h	;a7a0   NEXT
	defb 000h
l30790_fin:

; Se dispara?
l30800:	defw l30800_fin,30800		;a7a2   30800
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;a7a6   PSET(16,172):
	defb 091h,023h,012h,02ch,022h,0bch,0ach,0b9h,0deh,0b7h,03fh,020h,05bh,059h,05dh,06fh,072h,05bh,04eh,05dh,022h,03bh	;a7af   PRINT#1,"シャケ゛キ? [Y]or[N]";
	defb 000h
l30800_fin:
;     Disparas? [Y] si, [N] no
l30810:	defw l30810_fin,30810		;a7c6   30810
	defb 08dh,00eh,050h,0c3h	;a7ca   GOSUB50000
	defb 000h
l30810_fin:
l30820:	defw l30820_fin,30820		;a7cf   30820
	defb 08bh,049h,024h,0efh,022h,04eh,022h,0f7h,049h,024h,0efh,022h,06eh,022h,0dah	;a7d3   IFI$="N"ORI$="n"THEN
	defb 08dh,00eh,038h,0c7h,03ah	;a7e2   GOSUB51000:
	defb 08eh	;a7e7   RETURN
	defb 000h
l30820_fin:
l30830:	defw l30830_fin,30830		;a7e9   30830
	defb 08bh,049h,024h,0f0h,0eeh,022h,079h,022h,0f6h,049h,024h,0f0h,0eeh,022h,059h,022h,0dah	;a7ed   IFI$<>"y"ANDI$<>"Y"THEN
	defb 00eh,05ah,078h	;a7fe   30810
	defb 000h
l30830_fin:

; Cuantas veces? Si no quedan cargas (0 o menos) ningun numero vale, y de aqui no se sale
l30840:	defw l30840_fin,30840		;a802   30840
	defb 08bh,052h,04fh,0efh,012h,0dah	;a806   IFRO=1THEN
	defb 020h,052h,052h,0efh,012h,03ah	;a80c    RR=1:
	defb 089h,00eh,0b4h,078h	;a812   GOTO30900
	defb 000h
l30840_fin:
l30850:	defw l30850_fin,30850		;a817   30850
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;a81b   PSET(16,172):
	defb 091h,023h,012h,02ch,0e4h,022h,0c5h,0ddh,0b6h,0b2h,020h,0bah,0b3h,0b9h,0deh,0b7h,03fh,020h,05bh,031h,05dh,02dh,05bh,023h	;a824   PRINT#1,USING"ナンカイ コウケ゛キ? [1]-[#]";RO
	defb 05dh,022h,03bh,052h,04fh	;a83c
	defb 000h
l30850_fin:
;     Cuantas veces? De 1 a #
l30860:	defw l30860_fin,30860		;a842   30860
	defb 08dh,00eh,050h,0c3h	;a846   GOSUB50000
	defb 000h
l30860_fin:
l30870:	defw l30870_fin,30870		;a84b   30870
	defb 08bh,049h,024h,0f0h,022h,031h,022h,0f7h,049h,024h,0eeh,022h,033h,022h,0dah	;a84f   IFI$<"1"ORI$>"3"THEN
	defb 00eh,08ch,078h	;a85e   30860
	defb 000h
l30870_fin:
l30880:	defw l30880_fin,30880		;a862   30880
	defb 052h,052h,0efh,0ffh,094h,028h,049h,024h,029h,03ah	;a866   RR=VAL(I$):
	defb 08bh,052h,052h,0eeh,052h,04fh,020h,0dah	;a870   IFRR>RO THEN
	defb 00eh,08ch,078h	;a878   30860
	defb 000h
l30880_fin:

; La casilla, a mano, dos cifras para X y dos para Y: se puede tirar a ciegas
l30900:	defw l30900_fin,30900		;a87c   30900
	defb 082h,049h,034h,0efh,012h,0d9h,052h,052h,03ah	;a880   FORI4=1TORR:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;a889   PSET(16,172):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,01ch,029h,03bh	;a892   PRINT#1,SPACE$(28);
	defb 000h
l30900_fin:
l30910:	defw l30910_fin,30910		;a89e   30910
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;a8a2   PSET(16,172):
	defb 091h,023h,012h,02ch,022h,0c4h,0deh,0bah,020h,0a6h,020h,03fh,03bh	;a8ab   PRINT#1,"ト゛コ ヲ ?;
	defb 000h
l30910_fin:
;     A donde?
l30920:	defw l30920_fin,30920		;a8b9   30920
	defb 0c2h,028h,00fh,030h,02ch,00fh,0b4h,029h,03ah	;a8bd   PSET(48,180):
	defb 091h,023h,012h,02ch,022h,058h,03dh,022h,03bh	;a8c6   PRINT#1,"X=";
	defb 000h
l30920_fin:
l30930:	defw l30930_fin,30930		;a8d0   30930
	defb 04ch,041h,0efh,00fh,048h,03ah	;a8d4   LA=72:
	defb 04ch,042h,0efh,00fh,0b4h,03ah	;a8da   LB=180:
	defb 08dh,00eh,008h,0cfh	;a8e0   GOSUB53000
	defb 000h
l30930_fin:
l30940:	defw l30940_fin,30940		;a8e5   30940
	defb 046h,058h,0efh,0ffh,094h,028h,046h,024h,029h,03ah	;a8e9   FX=VAL(F$):
	defb 08bh,046h,058h,0f0h,012h,0f7h,046h,058h,0eeh,00fh,024h,0f7h,0ffh,086h,028h,046h,058h,0f2h,041h,028h,04dh,02ch,016h,029h	;a8f3   IFFX<1ORFX>36ORABS(FX-A(M,5))>8THEN
	defb 029h,0eeh,019h,0dah	;a90b
	defb 0c0h,03ah	;a90f   BEEP:
	defb 089h,00eh,0beh,078h	;a911   GOTO30910
	defb 000h
l30940_fin:
l30950:	defw l30950_fin,30950		;a916   30950
	defb 0c2h,028h,00fh,030h,02ch,00fh,0bch,029h,03ah	;a91a   PSET(48,188):
	defb 091h,023h,012h,02ch,022h,059h,03dh,022h,03bh	;a923   PRINT#1,"Y=";
	defb 000h
l30950_fin:
l30960:	defw l30960_fin,30960		;a92d   30960
	defb 04ch,041h,0efh,00fh,048h,03ah	;a931   LA=72:
	defb 04ch,042h,0efh,00fh,0bch,03ah	;a937   LB=188:
	defb 08dh,00eh,008h,0cfh	;a93d   GOSUB53000
	defb 000h
l30960_fin:
l30970:	defw l30970_fin,30970		;a942   30970
	defb 046h,059h,0efh,0ffh,094h,028h,046h,024h,029h,03ah	;a946   FY=VAL(F$):
	defb 08bh,046h,059h,0f0h,012h,0f7h,046h,059h,0eeh,00fh,024h,0f7h,0ffh,086h,028h,046h,059h,0f2h,041h,028h,04dh,02ch,017h,029h	;a950   IFFY<1ORFY>36ORABS(FY-A(M,6))>8THEN
	defb 029h,0eeh,019h,0dah	;a968
	defb 0c0h,03ah	;a96c   BEEP:
	defb 089h,00eh,0e6h,078h	;a96e   GOTO30950
	defb 000h
l30970_fin:

; Lo que pare el tiro por el camino: un edificio o un arbol
l30980:	defw l30980_fin,30980		;a973   30980
	defb 04ch,052h,0efh,011h,03ah	;a977   LR=0:
	defb 041h,031h,0efh,041h,028h,04dh,02ch,016h,029h,03ah	;a97c   A1=A(M,5):
	defb 041h,032h,0efh,041h,028h,04dh,02ch,017h,029h,03ah	;a986   A2=A(M,6):
	defb 041h,033h,0efh,046h,058h,03ah	;a990   A3=FX:
	defb 041h,034h,0efh,046h,059h,03ah	;a996   A4=FY:
	defb 08dh,00eh,0b4h,0c3h,03ah	;a99c   GOSUB50100:
	defb 08bh,04ch,052h,0efh,016h,0dah	;a9a1   IFLR=5THEN
	defb 04ch,04dh,024h,0efh,022h,0c0h,0c3h,0d3h,0c9h,0c6h,020h,0b1h,0c0h,0afh,0c0h,021h,022h,03ah	;a9a7   LM$="タテモノニ アタッタ!":
	defb 08dh,00eh,080h,0edh,03ah	;a9b9   GOSUB60800:
	defb 089h,00eh,09ch,07ch	;a9be   GOTO31900
	defb 000h
l30980_fin:
;     Ha dado en un edificio!
l30990:	defw l30990_fin,30990		;a9c3   30990
	defb 08bh,04ch,052h,0efh,013h,0dah	;a9c7   IFLR=2THEN
	defb 04ch,04dh,024h,0efh,022h,0c4h,0c1h,0adh,0b3h,020h,0b7h,020h,0c6h,0b1h,0c0h,0afh,0c0h,021h,022h,03ah	;a9cd   LM$="トチュウ キ ニアタッタ!":
	defb 08dh,00eh,080h,0edh,03ah	;a9e1   GOSUB60800:
	defb 089h,00eh,09ch,07ch	;a9e6   GOTO31900
	defb 000h
l30990_fin:
;     Ha dado en un arbol por el camino!

; El primer enemigo que haya en esa casilla, se vea o no
l31000:	defw l31000_fin,31000		;a9eb   31000
	defb 049h,036h,0efh,0f2h,012h,03ah	;a9ef   I6=-1:
	defb 082h,049h,035h,0efh,011h,0d9h,046h,04dh	;a9f5   FORI5=0TOFM
	defb 000h
l31000_fin:
l31010:	defw l31010_fin,31010		;a9fe   31010
	defb 08bh,046h,058h,0f0h,0eeh,042h,028h,049h,035h,02ch,016h,029h,0f7h,046h,059h,0f0h,0eeh,042h,028h,049h,035h,02ch,017h,029h	;aa02   IFFX<>B(I5,5)ORFY<>B(I5,6)ORB(I5,4)<1THEN
	defb 0f7h,042h,028h,049h,035h,02ch,015h,029h,0f0h,012h,0dah	;aa1a
	defb 00eh,072h,079h	;aa25   31090
	defb 000h
l31010_fin:
l31020:	defw l31020_fin,31020		;aa29   31020
	defb 049h,036h,0efh,049h,035h,03ah	;aa2d   I6=I5:
	defb 049h,035h,0efh,046h,04dh	;aa33   I5=FM
	defb 000h
l31020_fin:
l31090:	defw l31090_fin,31090		;aa39   31090
	defb 083h	;aa3d   NEXT
	defb 000h
l31090_fin:
l31100:	defw l31100_fin,31100		;aa3f   31100
	defb 08bh,049h,036h,0f0h,011h,0dah	;aa43   IFI6<0THEN
	defb 04ch,04dh,024h,0efh,022h,0c3h,0b7h,020h,0cah,0afh,0b9h,0ddh,0c3h,0deh,0b7h,0bdh,0deh,020h,020h,020h,021h,022h,03ah	;aa49   LM$="テキ ハッケンテ゛キス゛   !":
	defb 08dh,00eh,080h,0edh,03ah	;aa60   GOSUB60800:
	defb 089h,00eh,09ch,07ch	;aa65   GOTO31900
	defb 000h
l31100_fin:
;     No se ha encontrado al enemigo

; Cuatro tiros por hombre, diez con ametralladora; la mitad si el blanco esta en bosque o en un edificio. Aciertan 16 de cada 100
l31200:	defw l31200_fin,31200		;aa6a   31200
	defb 044h,057h,0efh,011h,03ah	;aa6e   DW=0:
	defb 042h,050h,0efh,041h,028h,04dh,02ch,015h,029h,0f3h,015h,03ah	;aa73   BP=A(M,4)*4:
	defb 08bh,04dh,0eeh,01ah,0dah	;aa7f   IFM>9THEN
	defb 042h,050h,0efh,042h,050h,0f3h,01dh,041h,025h,000h,000h	;aa84   BP=BP*2.5
	defb 000h
l31200_fin:
l31205:	defw l31205_fin,31205		;aa90   31205
	defb 047h,047h,0efh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,046h,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,046h,058h,0f2h,012h	;aa94   GG=VPEEK(&HF000+(FY-1)*36+FX-1):
	defb 029h,03ah	;aaac
	defb 08bh,047h,047h,0efh,013h,0f7h,047h,047h,0efh,016h,0dah	;aaae   IFGG=2ORGG=5THEN
	defb 042h,050h,0efh,042h,050h,0f4h,013h	;aab9   BP=BP/2
	defb 000h
l31205_fin:
l31210:	defw l31210_fin,31210		;aac1   31210
	defb 082h,049h,035h,0efh,012h,0d9h,042h,050h	;aac5   FORI5=1TOBP
	defb 000h
l31210_fin:
l31220:	defw l31220_fin,31220		;aace   31220
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,084h,000h,000h,0dah	;aad2   IFRND(1)>.84THEN
	defb 044h,057h,0efh,044h,057h,0f1h,012h	;aadf   DW=DW+1
	defb 000h
l31220_fin:
l31230:	defw l31230_fin,31230		;aae7   31230
	defb 083h	;aaeb   NEXT
	defb 000h
l31230_fin:

; El resultado. Al enemigo las bajas no lo dejan clavado
l31240:	defw l31240_fin,31240		;aaed   31240
	defb 047h,047h,0efh,049h,036h,03ah	;aaf1   GG=I6:
	defb 08dh,00eh,0f0h,0ebh,03ah	;aaf7   GOSUB60400:
	defb 08bh,044h,057h,0efh,011h,0dah	;aafc   IFDW=0THEN
	defb 04ch,04dh,024h,0efh,022h,0bah,0b3h,0b6h,020h,0c5h,0bch,021h,022h,03ah	;ab02   LM$="コウカ ナシ!":
	defb 08dh,00eh,080h,0edh,03ah	;ab10   GOSUB60800:
	defb 089h,00eh,09ch,07ch	;ab15   GOTO31900
	defb 000h
l31240_fin:
;     Sin efecto!
l31250:	defw l31250_fin,31250		;ab1a   31250
	defb 08bh,044h,057h,0f0h,042h,028h,049h,036h,02ch,015h,029h,0dah	;ab1e   IFDW<B(I6,4)THEN
	defb 04ch,04dh,024h,0efh,022h,0beh,0ddh,0b6h,020h,0b1h,0d8h,021h,022h,03ah	;ab2a   LM$="センカ アリ!":
	defb 08dh,00eh,080h,0edh,03ah	;ab38   GOSUB60800:
	defb 03ah	;ab3d   :
	defb 042h,028h,049h,036h,02ch,015h,029h,0efh,042h,028h,049h,036h,02ch,015h,029h,0f2h,044h,057h,03ah	;ab3e   B(I6,4)=B(I6,4)-DW:
	defb 089h,00eh,09ch,07ch	;ab51   GOTO31900
	defb 000h
l31250_fin:
;     Tocado!
l31260:	defw l31260_fin,31260		;ab56   31260
	defb 04ch,04dh,024h,0efh,022h,0c3h,0b7h,0cch,0deh,0c0h,0b2h,020h,0b6h,0b2h,0d2h,0c2h,021h,022h,03ah	;ab5a   LM$="テキフ゛タイ カイメツ!":
	defb 08dh,00eh,080h,0edh,03ah	;ab6d   GOSUB60800:
	defb 047h,047h,0efh,049h,036h,03ah	;ab72   GG=I6:
	defb 08dh,00eh,05eh,0ech	;ab78   GOSUB60510
	defb 000h
l31260_fin:
;     Peloton enemigo destruido!

; Una de cada cinco veces, el enemigo ve de donde sale el tiro. Se descuentan las cargas
l31900:	defw l31900_fin,31900		;ab7d   31900
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,080h,000h,000h,0dah	;ab81   IFRND(1)>.8THEN
	defb 041h,028h,04dh,02ch,01ah,029h,0efh,012h	;ab8e   A(M,9)=1
	defb 000h
l31900_fin:
l31910:	defw l31910_fin,31910		;ab97   31910
	defb 083h,03ah	;ab9b   NEXT:
	defb 041h,028h,04dh,02ch,012h,029h,0efh,041h,028h,04dh,02ch,012h,029h,0f2h,052h,052h,03ah	;ab9d   A(M,1)=A(M,1)-RR:
	defb 044h,055h,0efh,04dh,03ah	;abae   DU=M:
	defb 08dh,00eh,0a4h,0e7h	;abb3   GOSUB59300
	defb 000h
l31910_fin:
l32000:	defw l32000_fin,32000		;abb8   32000
	defb 08dh,00eh,038h,0c7h,03ah	;abbc   GOSUB51000:
	defb 08eh	;abc1   RETURN
	defb 000h
l32000_fin:

; EL ASALTO. Se pueden sumar los que estaban en la casilla de salida y no han actuado. Tres tiros por hombre, dos con ametralladora, y se gasta una carga aunque no quede. BP no se pone a cero antes: arrastra lo de los combates anteriores
l35000:	defw l35000_fin,35000		;abc3   35000
	defb 082h,04bh,0efh,011h,0d9h,00fh,00bh,03ah	;abc7   FORK=0TO11:
	defb 044h,028h,04bh,029h,0efh,011h,03ah	;abcf   D(K)=0:
	defb 08bh,04bh,0efh,04dh,020h,0dah	;abd6   IFK=M THEN
	defb 00eh,0feh,088h	;abdc   35070
	defb 000h
l35000_fin:
l35010:	defw l35010_fin,35010		;abe0   35010
	defb 08bh,041h,028h,04bh,02ch,015h,029h,0f0h,012h,0f7h,041h,028h,04bh,02ch,013h,029h,0f0h,0eeh,011h,0dah	;abe4   IFA(K,4)<1ORA(K,2)<>0THEN
	defb 00eh,012h,089h	;abf8   35090
	defb 000h
l35010_fin:
l35020:	defw l35020_fin,35020		;abfc   35020
	defb 08bh,041h,028h,04bh,02ch,016h,029h,0f0h,0eeh,058h,058h,020h,0f7h,041h,028h,04bh,02ch,017h,029h,0f0h,0eeh,059h,059h,020h	;ac00   IFA(K,5)<>XX ORA(K,6)<>YY THEN
	defb 0dah	;ac18
	defb 00eh,012h,089h	;ac19   35090
	defb 000h
l35020_fin:
l35030:	defw l35030_fin,35030		;ac1d   35030
	defb 08bh,028h,041h,028h,04bh,02ch,014h,029h,0efh,014h,0f6h,041h,028h,04bh,02ch,019h,029h,0f0h,013h,029h,0f7h,028h,041h,028h	;ac21   IF(A(K,3)=3ANDA(K,8)<2)OR(A(K,3)=2ANDA(K,8)<1)THEN
	defb 04bh,02ch,014h,029h,0efh,013h,0f6h,041h,028h,04bh,02ch,019h,029h,0f0h,012h,029h,0dah	;ac39
	defb 00eh,0e0h,088h	;ac4a   35040
	defb 03ah,0a1h,00eh,012h,089h	;ac4d   ELSE35090
	defb 000h
l35030_fin:
l35040:	defw l35040_fin,35040		;ac53   35040
	defb 08dh,00eh,038h,0c7h,03ah	;ac57   GOSUB51000:
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;ac5c   PSET(16,140):
	defb 091h,023h,012h,02ch,041h,024h,028h,04bh,029h,03bh,022h,0d3h,020h,0bah,0b3h,0b9h,0deh,0b7h,0c6h,020h,0bbh,0ddh,0b6h,03fh	;ac65   PRINT#1,A$(K);"モ コウケ゛キニ サンカ?"
	defb 022h	;ac7d
	defb 000h
l35040_fin:
;     : se suma tambien al ataque?
l35045:	defw l35045_fin,35045		;ac7f   35045
	defb 0c2h,028h,00fh,020h,02ch,00fh,094h,029h,03ah	;ac83   PSET(32,148):
	defb 091h,023h,012h,02ch,022h,05bh,059h,05dh,06fh,072h,05bh,04fh,074h,068h,065h,072h,05dh,03fh,022h,03bh	;ac8c   PRINT#1,"[Y]or[Other]?";
	defb 000h
l35045_fin:
;     [Y] si, otra tecla no?
l35050:	defw l35050_fin,35050		;aca1   35050
	defb 08dh,00eh,050h,0c3h,03ah	;aca5   GOSUB50000:
	defb 08bh,049h,024h,0f0h,0eeh,022h,059h,022h,0f6h,049h,024h,0f0h,0eeh,022h,079h,022h,0dah	;acaa   IFI$<>"Y"ANDI$<>"y"THEN
	defb 00eh,00dh,089h	;acbb   35085
	defb 000h
l35050_fin:
l35060:	defw l35060_fin,35060		;acbf   35060
	defb 047h,047h,0efh,04bh,03ah	;acc3   GG=K:
	defb 08dh,00eh,0f6h,0eah,03ah	;acc8   GOSUB60150:
	defb 041h,028h,04bh,02ch,016h,029h,0efh,041h,028h,04dh,02ch,016h,029h,03ah	;accd   A(K,5)=A(M,5):
	defb 041h,028h,04bh,02ch,017h,029h,0efh,041h,028h,04dh,02ch,017h,029h,03ah	;acdb   A(K,6)=A(M,6):
	defb 041h,028h,04bh,02ch,018h,029h,0efh,011h,03ah	;ace9   A(K,7)=0:
	defb 04dh,050h,0efh,04dh,050h,0f2h,013h,03ah	;acf2   MP=MP-2:
	defb 08dh,00eh,0dch,0e6h,03ah	;acfa   GOSUB59100:
	defb 044h,055h,0efh,04bh,03ah	;acff   DU=K:
	defb 08dh,00eh,008h,0e8h,03ah	;ad04   GOSUB59400:
	defb 047h,047h,0efh,04bh,03ah	;ad09   GG=K:
	defb 08dh,00eh,060h,0eah,03ah	;ad0e   GOSUB60000:
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,080h,000h,000h,0dah	;ad13   IFRND(1)>.8THEN
	defb 041h,028h,04bh,02ch,01ah,029h,0efh,012h	;ad20   A(K,9)=1
	defb 03ah,0a1h,041h,028h,04bh,02ch,01ah,029h,0efh,011h	;ad28   ELSEA(K,9)=0
	defb 000h
l35060_fin:
l35070:	defw l35070_fin,35070		;ad33   35070
	defb 044h,028h,04bh,029h,0efh,012h,03ah	;ad37   D(K)=1:
	defb 041h,028h,04bh,02ch,019h,029h,0efh,013h,03ah	;ad3e   A(K,8)=2:
	defb 041h,028h,04bh,02ch,012h,029h,0efh,041h,028h,04bh,02ch,012h,029h,0f2h,012h,03ah	;ad47   A(K,1)=A(K,1)-1:
	defb 044h,055h,0efh,04bh,03ah	;ad57   DU=K:
	defb 08dh,00eh,040h,0e7h,03ah	;ad5c   GOSUB59200:
	defb 08dh,00eh,0a4h,0e7h,03ah	;ad61   GOSUB59300:
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,05ah,05ah,020h,0dah	;ad66   IFRND(1)<ZZ THEN
	defb 041h,028h,04bh,02ch,01ah,029h,0efh,012h	;ad71   A(K,9)=1
	defb 000h
l35070_fin:
l35080:	defw l35080_fin,35080		;ad7a   35080
	defb 042h,050h,0efh,042h,050h,0f1h,041h,028h,04bh,02ch,015h,029h,0f3h,014h,03ah	;ad7e   BP=BP+A(K,4)*3:
	defb 08bh,04bh,0eeh,01ah,0dah	;ad8d   IFK>9THEN
	defb 042h,050h,0efh,042h,050h,0f2h,041h,028h,04bh,02ch,015h,029h	;ad92   BP=BP-A(K,4)
	defb 000h
l35080_fin:
l35085:	defw l35085_fin,35085		;ad9f   35085
	defb 08dh,00eh,038h,0c7h	;ada3   GOSUB51000
	defb 000h
l35085_fin:
l35090:	defw l35090_fin,35090		;ada8   35090
	defb 083h	;adac   NEXT
	defb 000h
l35090_fin:

; Los defensores: cuatro tiros por hombre; la ametralladora, doce si tenia orden de disparar y uno si no; la mitad si esta clavado. Sin municion, nada
l35100:	defw l35100_fin,35100		;adae   35100
	defb 045h,050h,0efh,011h,03ah	;adb2   EP=0:
	defb 045h,045h,0efh,011h,03ah	;adb7   EE=0:
	defb 082h,04bh,0efh,011h,0d9h,046h,04dh,03ah	;adbc   FORK=0TOFM:
	defb 045h,028h,04bh,029h,0efh,011h	;adc4   E(K)=0
	defb 000h
l35100_fin:
l35110:	defw l35110_fin,35110		;adcb   35110
	defb 08bh,042h,028h,04bh,02ch,015h,029h,0f0h,012h,0f7h,042h,028h,04bh,02ch,016h,029h,0f0h,0eeh,041h,028h,04dh,02ch,016h,029h	;adcf   IFB(K,4)<1ORB(K,5)<>A(M,5)ORB(K,6)<>A(M,6)THEN
	defb 0f7h,042h,028h,04bh,02ch,017h,029h,0f0h,0eeh,041h,028h,04dh,02ch,017h,029h,0dah	;ade7
	defb 00eh,076h,089h	;adf7   35190
	defb 000h
l35110_fin:
l35120:	defw l35120_fin,35120		;adfb   35120
	defb 045h,028h,04bh,029h,0efh,012h,03ah	;adff   E(K)=1:
	defb 045h,045h,0efh,012h,03ah	;ae06   EE=1:
	defb 08bh,020h,042h,028h,04bh,02ch,012h,029h,0f0h,012h,020h,0dah	;ae0b   IF B(K,1)<1 THEN
	defb 020h,00eh,076h,089h	;ae17    35190
	defb 000h
l35120_fin:
l35130:	defw l35130_fin,35130		;ae1c   35130
	defb 042h,028h,04bh,02ch,012h,029h,0efh,042h,028h,04bh,02ch,012h,029h,0f2h,012h,03ah	;ae20   B(K,1)=B(K,1)-1:
	defb 04ch,0efh,042h,028h,04bh,02ch,015h,029h,0f3h,015h,03ah	;ae30   L=B(K,4)*4:
	defb 08bh,0ffh,081h,028h,042h,024h,028h,04bh,029h,02ch,012h,029h,0f0h,0eeh,022h,0b7h,022h,0dah	;ae3b   IFLEFT$(B$(K),1)<>"キ"THEN
	defb 00eh,04eh,089h	;ae4d   35150
	defb 000h
l35130_fin:
l35140:	defw l35140_fin,35140		;ae51   35140
	defb 08bh,042h,028h,04bh,02ch,014h,029h,0efh,015h,0dah	;ae55   IFB(K,3)=4THEN
	defb 04ch,0efh,042h,028h,04bh,02ch,015h,029h,0f3h,00fh,00ch	;ae5f   L=B(K,4)*12
	defb 03ah,0a1h,04ch,0efh,042h,028h,04bh,02ch,015h,029h	;ae6a   ELSEL=B(K,4)
	defb 000h
l35140_fin:
l35150:	defw l35150_fin,35150		;ae75   35150
	defb 08bh,042h,028h,04bh,02ch,013h,029h,0f0h,0eeh,011h,0dah	;ae79   IFB(K,2)<>0THEN
	defb 04ch,0efh,04ch,0f4h,013h	;ae84   L=L/2
	defb 000h
l35150_fin:
l35160:	defw l35160_fin,35160		;ae8a   35160
	defb 045h,050h,0efh,045h,050h,0f1h,04ch	;ae8e   EP=EP+L
	defb 000h
l35160_fin:
l35190:	defw l35190_fin,35190		;ae96   35190
	defb 083h	;ae9a   NEXT
	defb 000h
l35190_fin:

; No habia nadie
l35200:	defw l35200_fin,35200		;ae9c   35200
	defb 08bh,045h,045h,0efh,011h,0dah	;aea0   IFEE=0THEN
	defb 0c2h,028h,00fh,010h,02ch,00fh,0c8h,029h,03ah	;aea6   PSET(16,200):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,020h,0bfh,0ddh,0bbh,0deh,0b2h,0beh,0bdh,0deh,021h,022h,03bh,03ah	;aeaf   PRINT#1,"テキ ソンサ゛イセス゛!";:
	defb 08dh,00eh,014h,0cdh,03ah	;aec3   GOSUB52500:
	defb 0c0h,03ah	;aec8   BEEP:
	defb 08dh,00eh,038h,0c7h,03ah	;aeca   GOSUB51000:
	defb 08eh	;aecf   RETURN
	defb 000h
l35200_fin:
;     No hay ningun enemigo!

; A luchar
l36000:	defw l36000_fin,36000		;aed1   36000
	defb 08dh,00eh,0c8h,0afh,03ah	;aed5   GOSUB45000:
	defb 08eh	;aeda   RETURN
	defb 000h
l36000_fin:

; El fuego conjunto de la linea 11300: los enemigos que haya en FX,FY. Como FX y FY son de recuadro y no de casilla, casi nunca hay ninguno
l40000:	defw l40000_fin,40000		;aedc   40000
	defb 04ch,0efh,011h,03ah	;aee0   L=0:
	defb 082h,04bh,0efh,011h,0d9h,046h,04dh,03ah	;aee4   FORK=0TOFM:
	defb 045h,028h,04bh,029h,0efh,011h	;aeec   E(K)=0
	defb 000h
l40000_fin:
l40010:	defw l40010_fin,40010		;aef3   40010
	defb 08bh,042h,028h,04bh,02ch,016h,029h,0f0h,0eeh,046h,058h,020h,0f7h,042h,028h,04bh,02ch,017h,029h,0f0h,0eeh,046h,059h,020h	;aef7   IFB(K,5)<>FX ORB(K,6)<>FY ORB(K,4)<1THEN
	defb 0f7h,042h,028h,04bh,02ch,015h,029h,0f0h,012h,0dah	;af0f
	defb 00eh,09ah,09ch	;af19   40090
	defb 000h
l40010_fin:
l40020:	defw l40020_fin,40020		;af1d   40020
	defb 045h,028h,04bh,029h,0efh,012h,03ah	;af21   E(K)=1:
	defb 04ch,0efh,04ch,0f1h,042h,028h,04bh,02ch,015h,029h	;af28   L=L+B(K,4)
	defb 000h
l40020_fin:
l40090:	defw l40090_fin,40090		;af33   40090
	defb 083h	;af37   NEXT
	defb 000h
l40090_fin:
l40095:	defw l40095_fin,40095		;af39   40095
	defb 08dh,00eh,038h,0c7h,03ah	;af3d   GOSUB51000:
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;af42   PSET(16,140):
	defb 091h,023h,012h,02ch,0e4h,022h,058h,03dh,023h,023h,020h,059h,03dh,023h,023h,020h,0cdh,0c9h,020h,0bah,0b3h,0b9h,0deh,0b7h	;af4b   PRINT#1,USING"X=## Y=## ヘノ コウケ゛キ゛";FX,FY
	defb 0deh,022h,03bh,046h,058h,02ch,046h,059h	;af63
	defb 000h
l40095_fin:
;     Ataque a X=## Y=## (el original dice kougegi, una errata)
l40097:	defw l40097_fin,40097		;af6c   40097
	defb 047h,047h,0efh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,046h,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,046h,058h,0f2h,012h	;af70   GG=VPEEK(&HF000+(FY-1)*36+FX-1):
	defb 029h,03ah	;af88
	defb 08bh,047h,047h,0efh,013h,0f7h,047h,047h,0efh,016h,0dah	;af8a   IFGG=2ORGG=5THEN
	defb 042h,050h,0efh,042h,050h,0f4h,013h	;af95   BP=BP/2
	defb 000h
l40097_fin:

; Se tiran los dados y se dice si hay danio, haya alguien o no
l40100:	defw l40100_fin,40100		;af9d   40100
	defb 044h,057h,0efh,011h,03ah	;afa1   DW=0:
	defb 082h,04bh,0efh,012h,0d9h,042h,050h	;afa6   FORK=1TOBP
	defb 000h
l40100_fin:
l40110:	defw l40110_fin,40110		;afae   40110
	defb 0c0h	;afb2   BEEP
	defb 000h
l40110_fin:
l40120:	defw l40120_fin,40120		;afb4   40120
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,084h,000h,000h,0dah	;afb8   IFRND(1)>.84THEN
	defb 044h,057h,0efh,044h,057h,0f1h,012h	;afc5   DW=DW+1
	defb 000h
l40120_fin:
l40130:	defw l40130_fin,40130		;afcd   40130
	defb 083h	;afd1   NEXT
	defb 000h
l40130_fin:
l40140:	defw l40140_fin,40140		;afd3   40140
	defb 08bh,044h,057h,0efh,011h,0dah	;afd7   IFDW=0THEN
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;afdd   PSET(16,156):
	defb 091h,023h,012h,02ch,022h,0bah,0b3h,0b6h,020h,0c5h,0bch,021h,022h,03bh,03ah	;afe6   PRINT#1,"コウカ ナシ!";:
	defb 089h,00eh,028h,0a0h	;aff5   GOTO41000
	defb 000h
l40140_fin:
;     Sin efecto!
l40150:	defw l40150_fin,40150		;affa   40150
	defb 0c2h,028h,00fh,010h,02ch,00fh,094h,029h,03ah	;affe   PSET(16,148):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,0c6h,020h,0cbh,0b6h,0deh,0b2h,021h,022h,03bh	;b007   PRINT#1,"テキニ ヒカ゛イ!";
	defb 000h
l40150_fin:
;     Bajas en el enemigo!

; Se reparte entre los que haya
l40200:	defw l40200_fin,40200		;b018   40200
	defb 049h,035h,0efh,011h,03ah	;b01c   I5=0:
	defb 08bh,044h,057h,0eeh,0efh,04ch,020h,0dah	;b021   IFDW>=L THEN
	defb 044h,057h,0efh,04ch	;b029   DW=L
	defb 000h
l40200_fin:
l40300:	defw l40300_fin,40300		;b02e   40300
	defb 082h,04bh,0efh,011h,0d9h,046h,04dh,03ah	;b032   FORK=0TOFM:
	defb 08bh,045h,028h,04bh,029h,0efh,011h,0dah	;b03a   IFE(K)=0THEN
	defb 00eh,02ah,09eh	;b042   40490
	defb 000h
l40300_fin:
l40310:	defw l40310_fin,40310		;b046   40310
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,0dah	;b04a   IFRND(1)>.5THEN
	defb 00eh,02ah,09eh	;b057   40490
	defb 000h
l40310_fin:
l40320:	defw l40320_fin,40320		;b05b   40320
	defb 042h,028h,04bh,02ch,015h,029h,0efh,042h,028h,04bh,02ch,015h,029h,0f2h,012h,03ah	;b05f   B(K,4)=B(K,4)-1:
	defb 08bh,042h,028h,04bh,02ch,015h,029h,0f0h,012h,0dah	;b06f   IFB(K,4)<1THEN
	defb 047h,047h,0efh,04bh,03ah	;b079   GG=K:
	defb 08dh,00eh,054h,0ech	;b07e   GOSUB60500
	defb 000h
l40320_fin:
l40330:	defw l40330_fin,40330		;b083   40330
	defb 044h,057h,0efh,044h,057h,0f2h,012h,03ah	;b087   DW=DW-1:
	defb 08bh,044h,057h,0f0h,012h,0dah	;b08f   IFDW<1THEN
	defb 04bh,0efh,046h,04dh	;b095   K=FM
	defb 000h
l40330_fin:
l40490:	defw l40490_fin,40490		;b09a   40490
	defb 083h	;b09e   NEXT
	defb 000h
l40490_fin:
l40500:	defw l40500_fin,40500		;b0a0   40500
	defb 08bh,044h,057h,0eeh,011h,0dah	;b0a4   IFDW>0THEN
	defb 00eh,06ch,09dh	;b0aa   40300
	defb 000h
l40500_fin:

; Cuantos pelotones han caido
l40600:	defw l40600_fin,40600		;b0ae   40600
	defb 08bh,049h,035h,0eeh,011h,0dah	;b0b2   IFI5>0THEN
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;b0b8   PSET(16,156):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,022h,03bh,049h,035h,03bh,022h,0cch,0deh,0c0h,0b2h,020h,0beh,0deh,0ddh,0d2h,0c2h,022h	;b0c1   PRINT#1,"テキ";I5;"フ゛タイ セ゛ンメツ";:
	defb 03bh,03ah	;b0d9
	defb 054h,050h,0efh,054h,050h,0f2h,049h,035h,0f3h,013h	;b0db   TP=TP-I5*2
	defb 000h
l40600_fin:
;     Enemigo:
;     pelotones aniquilados
l41000:	defw l41000_fin,41000		;b0e6   41000
	defb 08dh,00eh,014h,0cdh,03ah	;b0ea   GOSUB52500:
	defb 08dh,00eh,038h,0c7h,03ah	;b0ef   GOSUB51000:
	defb 08eh	;b0f4   RETURN
	defb 000h
l41000_fin:

; CUERPO A CUERPO. Un dado por tiro: acierta uno de cada cinco
l45000:	defw l45000_fin,45000		;b0f6   45000
	defb 08dh,00eh,038h,0c7h	;b0fa   GOSUB51000
	defb 000h
l45000_fin:
l45010:	defw l45010_fin,45010		;b0ff   45010
	defb 0c2h,028h,00fh,010h,02ch,00fh,08ch,029h,03ah	;b103   PSET(16,140):
	defb 091h,023h,012h,02ch,0e4h,022h,058h,03dh,023h,023h,020h,020h,059h,03dh,023h,023h,020h,0c9h,020h,0c0h,0c0h,0b6h,0b2h,020h	;b10c   PRINT#1,USING"X=##  Y=## ノ タタカイ ";A(M,5),A(M,6)
	defb 022h,03bh,041h,028h,04dh,02ch,016h,029h,02ch,041h,028h,04dh,02ch,017h,029h	;b124
	defb 000h
l45010_fin:
;     La lucha de X=## Y=##
l45100:	defw l45100_fin,45100		;b134   45100
	defb 044h,057h,0efh,011h,03ah	;b138   DW=0:
	defb 082h,04bh,0efh,012h,0d9h,042h,050h	;b13d   FORK=1TOBP
	defb 000h
l45100_fin:
l45110:	defw l45110_fin,45110		;b145   45110
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,080h,000h,000h,0dah	;b149   IFRND(1)>.8THEN
	defb 044h,057h,0efh,044h,057h,0f1h,012h	;b156   DW=DW+1
	defb 000h
l45110_fin:
l45120:	defw l45120_fin,45120		;b15e   45120
	defb 083h	;b162   NEXT
	defb 000h
l45120_fin:
l45130:	defw l45130_fin,45130		;b164   45130
	defb 044h,056h,0efh,011h,03ah	;b168   DV=0:
	defb 082h,04bh,0efh,012h,0d9h,045h,050h	;b16d   FORK=1TOEP
	defb 000h
l45130_fin:
l45140:	defw l45140_fin,45140		;b175   45140
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,080h,000h,000h,0dah	;b179   IFRND(1)>.8THEN
	defb 044h,056h,0efh,044h,056h,0f1h,012h	;b186   DV=DV+1
	defb 000h
l45140_fin:
l45150:	defw l45150_fin,45150		;b18e   45150
	defb 083h	;b192   NEXT
	defb 000h
l45150_fin:

; No puede haber mas bajas que hombres. Se dice el resultado
l45200:	defw l45200_fin,45200		;b194   45200
	defb 044h,055h,0efh,011h,03ah	;b198   DU=0:
	defb 082h,04bh,0efh,011h,0d9h,00fh,00bh,03ah	;b19d   FORK=0TO11:
	defb 08bh,044h,028h,04bh,029h,0efh,012h,0dah	;b1a5   IFD(K)=1THEN
	defb 044h,055h,0efh,044h,055h,0f1h,041h,028h,04bh,02ch,015h,029h	;b1ad   DU=DU+A(K,4)
	defb 000h
l45200_fin:
l45210:	defw l45210_fin,45210		;b1ba   45210
	defb 083h	;b1be   NEXT
	defb 000h
l45210_fin:
l45220:	defw l45220_fin,45220		;b1c0   45220
	defb 044h,054h,0efh,011h,03ah	;b1c4   DT=0:
	defb 082h,04bh,0efh,011h,0d9h,046h,04dh,03ah	;b1c9   FORK=0TOFM:
	defb 08bh,045h,028h,04bh,029h,0efh,012h,0dah	;b1d1   IFE(K)=1THEN
	defb 044h,054h,0efh,044h,054h,0f1h,042h,028h,04bh,02ch,015h,029h	;b1d9   DT=DT+B(K,4)
	defb 000h
l45220_fin:
l45230:	defw l45230_fin,45230		;b1e6   45230
	defb 083h	;b1ea   NEXT
	defb 000h
l45230_fin:
l45300:	defw l45300_fin,45300		;b1ec   45300
	defb 08bh,044h,057h,0eeh,044h,054h,020h,0dah	;b1f0   IFDW>DT THEN
	defb 044h,057h,0efh,044h,054h	;b1f8   DW=DT
	defb 000h
l45300_fin:
l45310:	defw l45310_fin,45310		;b1fe   45310
	defb 08bh,044h,056h,0eeh,044h,055h,020h,0dah	;b202   IFDV>DU THEN
	defb 044h,056h,0efh,044h,055h	;b20a   DV=DU
	defb 000h
l45310_fin:
l45320:	defw l45320_fin,45320		;b210   45320
	defb 0c2h,028h,00fh,010h,02ch,00fh,09ch,029h,03ah	;b214   PSET(16,156):
	defb 091h,023h,012h,02ch,022h,0cbh,0b6h,0deh,0b2h,020h,020h,022h,03bh,03ah	;b21d   PRINT#1,"ヒカ゛イ  ";:
	defb 091h,023h,012h,02ch,0e4h,022h,0d0h,0b6h,0c0h,03dh,023h,023h,020h,020h,0c3h,0b7h,03dh,023h,023h,022h,03bh,044h,056h,02ch	;b22b   PRINT#1,USING"ミカタ=##  テキ=##";DV,DW
	defb 044h,057h	;b243
	defb 000h
l45320_fin:
;     Bajas:
;     nuestras ##, suyas ##

; Se reparten las tuyas, de una en una y al azar. Con cero bajas tambien se da la primera vuelta, y puede caer uno de todas formas
l45400:	defw l45400_fin,45400		;b246   45400
	defb 082h,04bh,0efh,011h,0d9h,00fh,00bh,03ah	;b24a   FORK=0TO11:
	defb 08bh,044h,028h,04bh,029h,0efh,011h,0dah	;b252   IFD(K)=0THEN
	defb 00eh,0b2h,0b1h	;b25a   45490
	defb 000h
l45400_fin:
l45410:	defw l45410_fin,45410		;b25e   45410
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,0dah	;b262   IFRND(1)>.5THEN
	defb 047h,047h,0efh,04bh,03ah	;b26f   GG=K:
	defb 047h,031h,0efh,012h,03ah	;b274   G1=1:
	defb 08dh,00eh,0c4h,0eah	;b279   GOSUB60100
	defb 03ah,0a1h,00eh,0b2h,0b1h	;b27d   ELSE45490
	defb 000h
l45410_fin:
l45420:	defw l45420_fin,45420		;b283   45420
	defb 08bh,041h,028h,04bh,02ch,015h,029h,0f0h,012h,0dah	;b287   IFA(K,4)<1THEN
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a4h,029h,03ah	;b291   PSET(16,164):
	defb 091h,023h,012h,02ch,041h,024h,028h,04bh,029h,03bh,022h,0beh,0deh,0ddh,0d2h,0c2h,021h,022h,03bh,03ah	;b29a   PRINT#1,A$(K);"セ゛ンメツ!";:
	defb 049h,034h,0efh,04bh,03ah	;b2ae   I4=K:
	defb 08dh,00eh,02ch,0c9h,03ah	;b2b3   GOSUB51500:
	defb 044h,028h,04bh,029h,0efh,011h	;b2b8   D(K)=0
	defb 000h
l45420_fin:
;     Aniquilado!
l45430:	defw l45430_fin,45430		;b2bf   45430
	defb 044h,056h,0efh,044h,056h,0f2h,012h,03ah	;b2c3   DV=DV-1:
	defb 08bh,044h,056h,0f0h,012h,0dah	;b2cb   IFDV<1THEN
	defb 04bh,0efh,00fh,00bh	;b2d1   K=11
	defb 000h
l45430_fin:
l45490:	defw l45490_fin,45490		;b2d6   45490
	defb 083h,03ah	;b2da   NEXT:
	defb 08bh,044h,056h,0eeh,011h,0dah	;b2dc   IFDV>0THEN
	defb 00eh,058h,0b1h	;b2e2   45400
	defb 000h
l45490_fin:

; Las del enemigo, igual
l45500:	defw l45500_fin,45500		;b2e6   45500
	defb 049h,035h,0efh,011h,03ah	;b2ea   I5=0:
	defb 082h,04bh,0efh,011h,0d9h,046h,04dh,03ah	;b2ef   FORK=0TOFM:
	defb 08bh,045h,028h,04bh,029h,0efh,011h,0dah	;b2f7   IFE(K)=0THEN
	defb 00eh,016h,0b2h	;b2ff   45590
	defb 000h
l45500_fin:
l45510:	defw l45510_fin,45510		;b303   45510
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,0dah	;b307   IFRND(1)>.5THEN
	defb 042h,028h,04bh,02ch,015h,029h,0efh,042h,028h,04bh,02ch,015h,029h,0f2h,012h	;b314   B(K,4)=B(K,4)-1
	defb 03ah,0a1h,00eh,016h,0b2h	;b323   ELSE45590
	defb 000h
l45510_fin:
l45520:	defw l45520_fin,45520		;b329   45520
	defb 08bh,042h,028h,04bh,02ch,015h,029h,0f0h,012h,0dah	;b32d   IFB(K,4)<1THEN
	defb 047h,047h,0efh,04bh,03ah	;b337   GG=K:
	defb 08dh,00eh,054h,0ech	;b33c   GOSUB60500
	defb 000h
l45520_fin:
l45530:	defw l45530_fin,45530		;b341   45530
	defb 044h,057h,0efh,044h,057h,0f2h,012h,03ah	;b345   DW=DW-1:
	defb 08bh,044h,057h,0f0h,012h,0dah	;b34d   IFDW<1THEN
	defb 04bh,0efh,046h,04dh	;b353   K=FM
	defb 000h
l45530_fin:
l45590:	defw l45590_fin,45590		;b358   45590
	defb 083h,03ah	;b35c   NEXT:
	defb 08bh,044h,057h,0eeh,011h,0dah	;b35e   IFDW>0THEN
	defb 00eh,0bch,0b1h	;b364   45500
	defb 000h
l45590_fin:
l45600:	defw l45600_fin,45600		;b368   45600
	defb 08bh,049h,035h,0eeh,011h,0dah	;b36c   IFI5>0THEN
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;b372   PSET(16,172):
	defb 091h,023h,012h,02ch,022h,0c3h,0b7h,022h,03bh,049h,035h,03bh,022h,0cch,0deh,0c0h,0b2h,020h,0beh,0deh,0ddh,0d2h,0c2h,021h	;b37b   PRINT#1,"テキ";I5;"フ゛タイ セ゛ンメツ!";:
	defb 022h,03bh,03ah	;b393
	defb 08dh,00eh,014h,0cdh	;b396   GOSUB52500
	defb 000h
l45600_fin:
;     Enemigo:
;     pelotones aniquilados!

; Listo
l46000:	defw l46000_fin,46000		;b39b   46000
	defb 08dh,00eh,038h,0c7h,03ah	;b39f   GOSUB51000:
	defb 08eh	;b3a4   RETURN
	defb 000h
l46000_fin:

; Espera una tecla, gastando numeros al azar, y pita
l50000:	defw l50000_fin,50000		;b3a6   50000
	defb 049h,024h,0efh,0ech,03ah	;b3aa   I$=INKEY$:
	defb 08bh,049h,024h,0f0h,0eeh,022h,022h,0dah	;b3af   IFI$<>""THEN
	defb 00eh,050h,0c3h	;b3b7   50000
	defb 000h
l50000_fin:
l50010:	defw l50010_fin,50010		;b3bb   50010
	defb 049h,024h,0efh,0ech,03ah	;b3bf   I$=INKEY$:
	defb 044h,055h,0efh,0ffh,088h,028h,012h,029h,03ah	;b3c4   DU=RND(1):
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;b3cd   IFI$=""THEN
	defb 00eh,05ah,0c3h	;b3d4   50010
	defb 000h
l50010_fin:
l50020:	defw l50020_fin,50020		;b3d8   50020
	defb 0c0h,03ah	;b3dc   BEEP:
	defb 08eh	;b3de   RETURN
	defb 000h
l50020_fin:

; LA LINEA DE TIRO de A1,A2 a A3,A4. Con LD = 0 esta siempre libre. El angulo, con el arco tangente; en la misma fila lo pone a mano, siempre hacia la derecha: si el blanco esta a la izquierda, mira donde no es
l50100:	defw l50100_fin,50100		;b3e0   50100
	defb 08bh,04ch,044h,0efh,011h,0dah	;b3e4   IFLD=0THEN
	defb 08eh	;b3ea   RETURN
	defb 000h
l50100_fin:
l50110:	defw l50110_fin,50110		;b3ec   50110
	defb 08bh,041h,032h,0f2h,041h,034h,0efh,011h,0dah	;b3f0   IFA2-A4=0THEN
	defb 05ah,031h,0efh,01dh,041h,031h,041h,059h,0f4h,013h,03ah	;b3f9   Z1=3.14159/2:
	defb 089h,00eh,018h,0c4h	;b404   GOTO50200
	defb 000h
l50110_fin:
l50150:	defw l50150_fin,50150		;b409   50150
	defb 05ah,031h,0efh,0ffh,08eh,028h,028h,041h,031h,0f2h,041h,033h,029h,0f4h,028h,041h,032h,0f2h,041h,034h,029h,029h	;b40d   Z1=ATN((A1-A3)/(A2-A4))
	defb 000h
l50150_fin:
l50200:	defw l50200_fin,50200		;b424   50200
	defb 08bh,041h,032h,0f2h,041h,034h,0eeh,011h,0dah	;b428   IFA2-A4>0THEN
	defb 05ah,031h,0efh,05ah,031h,0f1h,01dh,041h,031h,041h,059h	;b431   Z1=Z1+3.14159
	defb 000h
l50200_fin:

; Casilla a casilla, sin contar la primera ni la ultima
l50210:	defw l50210_fin,50210		;b43d   50210
	defb 041h,038h,0efh,041h,031h,03ah	;b441   A8=A1:
	defb 041h,039h,0efh,041h,032h,03ah	;b447   A9=A2:
	defb 082h,041h,035h,0efh,012h,0d9h,0ffh,085h,028h,0ffh,087h,028h,028h,041h,031h,0f2h,041h,033h,029h,0f5h,013h,0f1h,028h,041h	;b44d   FORA5=1TOINT(SQR((A1-A3)^2+(A2-A4)^2))
	defb 032h,0f2h,041h,034h,029h,0f5h,013h,029h,029h	;b465
	defb 000h
l50210_fin:
l50220:	defw l50220_fin,50220		;b46f   50220
	defb 041h,036h,0efh,0ffh,085h,028h,0ffh,089h,028h,05ah,031h,029h,0f3h,041h,035h,029h,0f1h,041h,031h,03ah	;b473   A6=INT(SIN(Z1)*A5)+A1:
	defb 041h,037h,0efh,041h,032h,0f1h,0ffh,085h,028h,0ffh,08ch,028h,05ah,031h,029h,0f3h,041h,035h,029h	;b487   A7=A2+INT(COS(Z1)*A5)
	defb 000h
l50220_fin:
l50230:	defw l50230_fin,50230		;b49b   50230
	defb 08bh,028h,041h,036h,0efh,041h,038h,020h,0f6h,041h,037h,0efh,041h,039h,029h,0f7h,028h,041h,036h,0efh,041h,033h,020h,0f6h	;b49f   IF(A6=A8 ANDA7=A9)OR(A6=A3 ANDA7=A4)THEN
	defb 041h,037h,0efh,041h,034h,029h,0dah	;b4b7
	defb 00eh,0d6h,0c4h	;b4be   50390
	defb 000h
l50230_fin:
l50240:	defw l50240_fin,50240		;b4c2   50240
	defb 041h,038h,0efh,041h,036h,03ah	;b4c6   A8=A6:
	defb 041h,039h,0efh,041h,037h	;b4cc   A9=A7
	defb 000h
l50240_fin:
l50250:	defw l50250_fin,50250		;b4d2   50250
	defb 041h,030h,0efh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,041h,037h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,041h,036h,0f2h,012h	;b4d6   A0=VPEEK(&HF000+(A7-1)*36+A6-1)
	defb 029h	;b4ee
	defb 000h
l50250_fin:

; Del todo: un edificio la corta siempre y un bosque, una de cada dos
l50260:	defw l50260_fin,50260		;b4f0   50260
	defb 08bh,04ch,044h,0efh,013h,0f6h,028h,028h,041h,030h,0efh,013h,0f6h,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h	;b4f4   IFLD=2AND((A0=2ANDRND(1)>.5)ORA0=5)THEN
	defb 029h,0f7h,041h,030h,0efh,016h,029h,0dah	;b50c
	defb 041h,035h,0efh,00fh,064h,03ah	;b514   A5=100:
	defb 04ch,052h,0efh,041h,030h	;b51a   LR=A0
	defb 000h
l50260_fin:

; A medias: el edificio, una de cada dos, y el bosque, una de cada cuatro
l50270:	defw l50270_fin,50270		;b520   50270
	defb 08bh,04ch,044h,0efh,012h,0f6h,028h,028h,041h,030h,0efh,013h,0f6h,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,075h,000h,000h	;b524   IFLD=1AND((A0=2ANDRND(1)>.75)OR(A0=5ANDRND(1)>.5))THEN
	defb 029h,0f7h,028h,041h,030h,0efh,016h,0f6h,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,029h,029h,0dah	;b53c
	defb 041h,035h,0efh,00fh,064h,03ah	;b552   A5=100:
	defb 04ch,052h,0efh,041h,030h	;b558   LR=A0
	defb 000h
l50270_fin:

; LR queda a 0 si esta libre; si no, con lo que la corta
l50390:	defw l50390_fin,50390		;b55e   50390
	defb 083h	;b562   NEXT
	defb 000h
l50390_fin:
l50490:	defw l50490_fin,50490		;b564   50490
	defb 08eh	;b568   RETURN
	defb 000h
l50490_fin:

; Espera una tecla mientras el punto del peloton parpadea en el plano
l50500:	defw l50500_fin,50500		;b56a   50500
	defb 041h,058h,0efh,041h,028h,049h,02ch,016h,029h,03ah	;b56e   AX=A(I,5):
	defb 041h,059h,0efh,041h,028h,049h,02ch,017h,029h	;b578   AY=A(I,6)
	defb 000h
l50500_fin:
l50510:	defw l50510_fin,50510		;b582   50510
	defb 041h,043h,0efh,042h,043h,028h,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,041h,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,041h	;b586   AC=BC(VPEEK(&HF000+(AY-1)*36+AX-1))
	defb 058h,0f2h,012h,029h,029h	;b59e
	defb 000h
l50510_fin:
l50520:	defw l50520_fin,50520		;b5a4   50520
	defb 041h,058h,0efh,028h,028h,041h,058h,0f2h,012h,029h,0fch,014h,029h,0f3h,00fh,00ah,0f1h,028h,028h,041h,058h,0f2h,012h,029h	;b5a8   AX=((AX-1)\3)*10+((AX-1)MOD3)*3+329
	defb 0fbh,014h,029h,0f3h,014h,0f1h,01ch,049h,001h	;b5c0
	defb 000h
l50520_fin:
l50530:	defw l50530_fin,50530		;b5ca   50530
	defb 041h,059h,0efh,028h,028h,041h,059h,0f2h,012h,029h,0fch,014h,029h,0f3h,018h,0f1h,028h,028h,041h,059h,0f2h,012h,029h,0fbh	;b5ce   AY=((AY-1)\3)*7+((AY-1)MOD3)*2+1
	defb 014h,029h,0f3h,013h,0f1h,012h	;b5e6
	defb 000h
l50530_fin:
l50600:	defw l50600_fin,50600		;b5ed   50600
	defb 049h,024h,0efh,0ech	;b5f1   I$=INKEY$
	defb 000h
l50600_fin:
l50610:	defw l50610_fin,50610		;b5f6   50610
	defb 0afh,028h,041h,058h,02ch,041h,059h,029h,0f2h,028h,041h,058h,0f1h,013h,02ch,041h,059h,0f1h,012h,029h,02ch,043h,043h,028h	;b5fa   LINE(AX,AY)-(AX+2,AY+1),CC(AC),BF
	defb 041h,043h,029h,02ch,042h,046h	;b612
	defb 000h
l50610_fin:
l50620:	defw l50620_fin,50620		;b619   50620
	defb 082h,044h,031h,0efh,012h,0d9h,00fh,019h,03ah	;b61d   FORD1=1TO25:
	defb 083h	;b626   NEXT
	defb 000h
l50620_fin:
l50630:	defw l50630_fin,50630		;b628   50630
	defb 0afh,028h,041h,058h,02ch,041h,059h,029h,0f2h,028h,041h,058h,0f1h,013h,02ch,041h,059h,0f1h,012h,029h,02ch,00fh,00fh,02ch	;b62c   LINE(AX,AY)-(AX+2,AY+1),15,BF
	defb 042h,046h	;b644
	defb 000h
l50630_fin:
l50640:	defw l50640_fin,50640		;b647   50640
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;b64b   IFI$=""THEN
	defb 00eh,0a8h,0c5h	;b652   50600
	defb 03ah,0a1h,0c0h,03ah	;b655   ELSEBEEP:
	defb 08eh	;b659   RETURN
	defb 000h
l50640_fin:

; Borra el recuadro de los mensajes
l51000:	defw l51000_fin,51000		;b65b   51000
	defb 0afh,028h,00fh,00fh,02ch,00fh,088h,029h,0f2h,028h,00fh,0f6h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h,03ah	;b65f   LINE(15,136)-(246,211),1,BF:
	defb 08eh	;b675   RETURN
	defb 000h
l51000_fin:

; Un peloton propio deshecho: sus dos puntos se pierden
l51500:	defw l51500_fin,51500		;b677   51500
	defb 04dh,050h,0efh,04dh,050h,0f2h,013h,03ah	;b67b   MP=MP-2:
	defb 08dh,00eh,0dch,0e6h	;b683   GOSUB59100
	defb 000h
l51500_fin:

; Se borra del plano, de la ventana y de la lista
l51600:	defw l51600_fin,51600		;b688   51600
	defb 047h,047h,0efh,049h,034h,03ah	;b68c   GG=I4:
	defb 08dh,00eh,0f6h,0eah	;b692   GOSUB60150
	defb 000h
l51600_fin:
l51800:	defw l51800_fin,51800		;b697   51800
	defb 082h,049h,037h,0efh,011h,0d9h,01ah,03ah	;b69b   FORI7=0TO9:
	defb 041h,028h,049h,034h,02ch,049h,037h,029h,0efh,011h,03ah	;b6a3   A(I4,I7)=0:
	defb 083h,03ah	;b6ae   NEXT:
	defb 0c2h,028h,00fh,0fah,02ch,049h,034h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;b6b0   PSET(250,I4*8+96):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,01eh,029h	;b6be   PRINT#1,SPACE$(30)
	defb 000h
l51800_fin:
l51900:	defw l51900_fin,51900		;b6c9   51900
	defb 08eh	;b6cd   RETURN
	defb 000h
l51900_fin:

; Borra la lista
l52000:	defw l52000_fin,52000		;b6cf   52000
	defb 0afh,028h,00fh,0fah,02ch,00fh,060h,029h,0f2h,028h,01ch,0ech,001h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h,03ah	;b6d3   LINE(250,96)-(492,211),1,BF:
	defb 08eh	;b6ea   RETURN
	defb 000h
l52000_fin:

; Dos esperas, larga y corta
l52500:	defw l52500_fin,52500		;b6ec   52500
	defb 082h,044h,039h,0efh,012h,0d9h,01ch,0fch,008h,03ah	;b6f0   FORD9=1TO2300:
	defb 083h,03ah	;b6fa   NEXT:
	defb 08eh	;b6fc   RETURN
	defb 000h
l52500_fin:
l52800:	defw l52800_fin,52800		;b6fe   52800
	defb 082h,044h,039h,0efh,012h,0d9h,01ch,058h,002h,03ah	;b702   FORD9=1TO600:
	defb 083h,03ah	;b70c   NEXT:
	defb 08eh	;b70e   RETURN
	defb 000h
l52800_fin:

; Pide un numero de dos cifras
l53000:	defw l53000_fin,53000		;b710   53000
	defb 046h,024h,0efh,022h,030h,030h,022h	;b714   F$="00"
	defb 000h
l53000_fin:
l53100:	defw l53100_fin,53100		;b71c   53100
	defb 0c2h,028h,04ch,041h,02ch,04ch,042h,029h,03ah	;b720   PSET(LA,LB):
	defb 091h,023h,012h,02ch,046h,024h,03bh	;b729   PRINT#1,F$;
	defb 000h
l53100_fin:
l53110:	defw l53110_fin,53110		;b731   53110
	defb 08dh,00eh,050h,0c3h	;b735   GOSUB50000
	defb 000h
l53110_fin:
l53120:	defw l53120_fin,53120		;b73a   53120
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah	;b73e   IFI$=CHR$(13)THEN
	defb 08eh	;b749   RETURN
	defb 000h
l53120_fin:
l53130:	defw l53130_fin,53130		;b74b   53130
	defb 08bh,049h,024h,0f0h,022h,030h,022h,0f7h,049h,024h,0eeh,022h,039h,022h,0dah	;b74f   IFI$<"0"ORI$>"9"THEN
	defb 00eh,076h,0cfh	;b75e   53110
	defb 000h
l53130_fin:
l53140:	defw l53140_fin,53140		;b762   53140
	defb 046h,024h,0efh,0ffh,082h,028h,046h,024h,0f1h,049h,024h,02ch,013h,029h,03ah	;b766   F$=RIGHT$(F$+I$,2):
	defb 089h,00eh,06ch,0cfh	;b775   GOTO53100
	defb 000h
l53140_fin:

; "Pulsa una tecla": nadie lo llama
l54000:	defw l54000_fin,54000		;b77a   54000   (no se llega nunca)
	defb 0c2h,028h,00fh,018h,02ch,00fh,0bch,029h,03ah	;b77e   PSET(24,188):
	defb 091h,023h,012h,02ch,022h,048h,069h,074h,020h,041h,06eh,079h,020h,04bh,065h,079h,020h,021h,022h,03bh	;b787   PRINT#1,"Hit Any Key !";
	defb 000h
l54000_fin:
;     Pulsa una tecla!
l54010:	defw l54010_fin,54010		;b79c   54010   (no se llega nunca)
	defb 08dh,00eh,050h,0c3h	;b7a0   GOSUB50000
	defb 000h
l54010_fin:
l54020:	defw l54020_fin,54020		;b7a5   54020   (no se llega nunca)
	defb 0c2h,028h,00fh,018h,02ch,00fh,0bch,029h,03ah	;b7a9   PSET(24,188):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,00fh,029h,03bh	;b7b2   PRINT#1,SPACE$(15);
	defb 000h
l54020_fin:
l54030:	defw l54030_fin,54030		;b7be   54030   (no se llega nunca)
	defb 08eh	;b7c2   RETURN
	defb 000h
l54030_fin:

; La lista: letra, nombre, casilla, hombres, cargas y orden
l55000:	defw l55000_fin,55000		;b7c4   55000
	defb 082h,044h,055h,0efh,011h,0d9h,00fh,00bh	;b7c8   FORDU=0TO11
	defb 000h
l55000_fin:
l55010:	defw l55010_fin,55010		;b7d1   55010
	defb 08dh,00eh,0cch,0d8h	;b7d5   GOSUB55500
	defb 000h
l55010_fin:
l55090:	defw l55090_fin,55090		;b7da   55090
	defb 083h	;b7de   NEXT
	defb 000h
l55090_fin:
l55200:	defw l55200_fin,55200		;b7e0   55200
	defb 08eh	;b7e4   RETURN
	defb 000h
l55200_fin:
l55500:	defw l55500_fin,55500		;b7e6   55500
	defb 08bh,041h,028h,044h,055h,02ch,015h,029h,0f0h,012h,0dah	;b7ea   IFA(DU,4)<1THEN
	defb 08eh	;b7f5   RETURN
	defb 000h
l55500_fin:
l55510:	defw l55510_fin,55510		;b7f7   55510
	defb 0c2h,028h,00fh,0fah,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;b7fb   PSET(250,DU*8+96):
	defb 091h,023h,012h,02ch,0ffh,096h,028h,00fh,041h,0f1h,044h,055h,029h,03bh,022h,03ah,022h,03bh,03ah	;b809   PRINT#1,CHR$(65+DU);":";:
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,026h,020h,023h,023h,0b0h,023h,023h,03ah,020h,023h	;b81c   PRINT#1,USING"&       & ##ー##: #";A$(DU),A(DU,5),A(DU,6),A(DU,4)
	defb 022h,03bh,041h,024h,028h,044h,055h,029h,02ch,041h,028h,044h,055h,02ch,016h,029h,02ch,041h,028h,044h,055h,02ch,017h,029h	;b834
	defb 02ch,041h,028h,044h,055h,02ch,015h,029h	;b84c
	defb 000h
l55510_fin:
l55520:	defw l55520_fin,55520		;b855   55520
	defb 08dh,020h,00eh,0a4h,0e7h	;b859   GOSUB 59300
	defb 000h
l55520_fin:
l55540:	defw l55540_fin,55540		;b85f   55540
	defb 0c2h,028h,01ch,0bah,001h,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;b863   PSET(442,DU*8+96):
	defb 08bh,041h,028h,044h,055h,02ch,013h,029h,0efh,012h,0f7h,041h,028h,044h,055h,02ch,013h,029h,0efh,013h,0dah	;b872   IFA(DU,2)=1ORA(DU,2)=2THEN
	defb 091h,023h,012h,02ch,022h,0b8h,0b7h,0deh,0c2h,0deh,0b9h,022h,03bh,03ah	;b887   PRINT#1,"クキ゛ツ゛ケ";:
	defb 08eh	;b895   RETURN
	defb 000h
l55540_fin:
;     Clavado
l55560:	defw l55560_fin,55560		;b897   55560
	defb 091h,023h,012h,02ch,043h,024h,028h,041h,028h,044h,055h,02ch,014h,029h,029h,03bh,03ah	;b89b   PRINT#1,C$(A(DU,3));:
	defb 08eh	;b8ac   RETURN
	defb 000h
l55560_fin:

; Espera una tecla. Los cursores mueven la ventana tres recuadros y siguen esperando
l56000:	defw l56000_fin,56000		;b8ae   56000
	defb 08bh,047h,046h,0efh,012h,0dah	;b8b2   IFGF=1THEN
	defb 08dh,00eh,050h,0c3h	;b8b8   GOSUB50000
	defb 03ah,0a1h,08dh,00eh,044h,0c5h	;b8bc   ELSEGOSUB50500
	defb 000h
l56000_fin:
l56010:	defw l56010_fin,56010		;b8c3   56010
	defb 08bh,049h,024h,0f0h,0ffh,096h,028h,00fh,01ch,029h,0f7h,049h,024h,0eeh,0ffh,096h,028h,00fh,01fh,029h,0dah	;b8c7   IFI$<CHR$(28)ORI$>CHR$(31)THEN
	defb 08dh,00eh,044h,0deh,03ah	;b8dc   GOSUB56900:
	defb 08eh	;b8e1   RETURN
	defb 000h
l56010_fin:
l56020:	defw l56020_fin,56020		;b8e3   56020
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01ch,029h,0dah	;b8e7   IFI$=CHR$(28)THEN
	defb 048h,058h,0efh,048h,058h,0f1h,014h	;b8f2   HX=HX+3
	defb 000h
l56020_fin:
l56030:	defw l56030_fin,56030		;b8fa   56030
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01dh,029h,0dah	;b8fe   IFI$=CHR$(29)THEN
	defb 048h,058h,0efh,048h,058h,0f2h,014h	;b909   HX=HX-3
	defb 000h
l56030_fin:
l56040:	defw l56040_fin,56040		;b911   56040
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01eh,029h,0dah	;b915   IFI$=CHR$(30)THEN
	defb 048h,059h,0efh,048h,059h,0f2h,014h	;b920   HY=HY-3
	defb 000h
l56040_fin:
l56050:	defw l56050_fin,56050		;b928   56050
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01fh,029h,0dah	;b92c   IFI$=CHR$(31)THEN
	defb 048h,059h,0efh,048h,059h,0f1h,014h	;b937   HY=HY+3
	defb 000h
l56050_fin:
l56100:	defw l56100_fin,56100		;b93f   56100
	defb 08dh,00eh,0fch,0e9h,03ah	;b943   GOSUB59900:
	defb 08dh,00eh,044h,0deh	;b948   GOSUB56900
	defb 000h
l56100_fin:
l56220:	defw l56220_fin,56220		;b94d   56220
	defb 089h,00eh,0c0h,0dah	;b951   GOTO56000
	defb 000h
l56220_fin:

; La ventana, encima de un peloton
l56500:	defw l56500_fin,56500		;b956   56500
	defb 048h,058h,0efh,028h,041h,028h,04dh,02ch,016h,029h,0f2h,012h,029h,0fch,014h,03ah	;b95a   HX=(A(M,5)-1)\3:
	defb 048h,059h,0efh,028h,041h,028h,04dh,02ch,017h,029h,0f2h,012h,029h,020h,0fch,020h,014h	;b96a   HY=(A(M,6)-1) \ 3
	defb 000h
l56500_fin:
l56510:	defw l56510_fin,56510		;b97c   56510
	defb 08dh,00eh,0fch,0e9h,03ah	;b980   GOSUB59900:
	defb 08eh	;b985   RETURN
	defb 000h
l56510_fin:

; Vacia el teclado
l56900:	defw l56900_fin,56900		;b987   56900
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah	;b98b   IFINKEY$<>""THEN
	defb 00eh,044h,0deh	;b992   56900
	defb 000h
l56900_fin:
l56910:	defw l56910_fin,56910		;b996   56910
	defb 08eh	;b99a   RETURN
	defb 000h
l56910_fin:

; LA VENTANA de 9 x 9 casillas: marco, coordenadas, terreno (con el codigo maquina), propios y enemigos vistos
l57000:	defw l57000_fin,57000		;b99c   57000
	defb 08bh,048h,058h,0efh,049h,058h,020h,0f6h,048h,059h,0efh,049h,059h,020h,0dah	;b9a0   IFHX=IX ANDHY=IY THEN
	defb 00eh,016h,0dfh	;b9af   57110
	defb 03ah,0a1h,0afh,028h,01ch,048h,001h,0f1h,028h,049h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,049h,059h,0f2h,012h,029h	;b9b2   ELSELINE(328+(IX-1)*10,(IY-1)*7)-(358+(IX-1)*10,21+(IY-1)*7),4,B
	defb 0f3h,018h,029h,0f2h,028h,01ch,066h,001h,0f1h,028h,049h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,00fh,015h,0f1h,028h,049h	;b9ca
	defb 059h,0f2h,012h,029h,0f3h,018h,029h,02ch,015h,02ch,042h	;b9e2
	defb 000h
l57000_fin:
l57010:	defw l57010_fin,57010		;b9ee   57010
	defb 0afh,028h,01ch,048h,001h,0f1h,028h,048h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,028h,048h,059h,0f2h,012h,029h,0f3h,018h	;b9f2   LINE(328+(HX-1)*10,(HY-1)*7)-(358+(HX-1)*10,21+(HY-1)*7),15,B
	defb 029h,0f2h,028h,01ch,066h,001h,0f1h,028h,048h,058h,0f2h,012h,029h,0f3h,00fh,00ah,02ch,00fh,015h,0f1h,028h,048h,059h,0f2h	;ba0a
	defb 012h,029h,0f3h,018h,029h,02ch,00fh,00fh,02ch,042h	;ba22
	defb 000h
l57010_fin:
l57020:	defw l57020_fin,57020		;ba2d   57020
	defb 0c2h,028h,00fh,0dah,02ch,00fh,02fh,029h,03ah	;ba31   PSET(218,47):
	defb 091h,023h,012h,02ch,0e4h,022h,058h,03dh,020h,023h,023h,0b0h,023h,023h,022h,03bh,028h,048h,058h,0f2h,012h,029h,0f3h,014h	;ba3a   PRINT#1,USING"X= ##ー##";(HX-1)*3+1,(HX-1)*3+9
	defb 0f1h,012h,02ch,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f1h,01ah	;ba52
	defb 000h
l57020_fin:
l57030:	defw l57030_fin,57030		;ba60   57030
	defb 0c2h,028h,00fh,0dah,02ch,00fh,039h,029h,03ah	;ba64   PSET(218,57):
	defb 091h,023h,012h,02ch,0e4h,022h,059h,03dh,020h,023h,023h,0b0h,023h,023h,022h,03bh,028h,048h,059h,0f2h,012h,029h,0f3h,014h	;ba6d   PRINT#1,USING"Y= ##ー##";(HY-1)*3+1,(HY-1)*3+9
	defb 0f1h,012h,02ch,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f1h,01ah	;ba85
	defb 000h
l57030_fin:
l57100:	defw l57100_fin,57100		;ba93   57100
	defb 098h,00ch,06fh,0ddh,02ch,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f1h,012h,03ah	;ba97   POKE&HDD6F,(HY-1)*3+1:
	defb 098h,00ch,06eh,0ddh,02ch,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f1h,012h,03ah	;baa7   POKE&HDD6E,(HX-1)*3+1:
	defb 097h,020h,0ddh,0efh,00ch,050h,0ddh,03ah	;bab7   DEF USR=&HDD50:
	defb 044h,055h,0efh,0ddh,028h,011h,029h	;babf   DU=USR(0)
	defb 000h
l57100_fin:
l57110:	defw l57110_fin,57110		;bac7   57110
	defb 082h,04ah,031h,0efh,011h,0d9h,00fh,00bh,03ah	;bacb   FORJ1=0TO11:
	defb 08bh,041h,028h,04ah,031h,02ch,015h,029h,0f0h,012h,0dah	;bad4   IFA(J1,4)<1THEN
	defb 00eh,034h,0dfh	;badf   57140
	defb 000h
l57110_fin:
l57130:	defw l57130_fin,57130		;bae3   57130
	defb 047h,047h,0efh,04ah,031h,03ah	;bae7   GG=J1:
	defb 08dh,00eh,060h,0eah	;baed   GOSUB60000
	defb 000h
l57130_fin:
l57140:	defw l57140_fin,57140		;baf2   57140
	defb 083h	;baf6   NEXT
	defb 000h
l57140_fin:
l57150:	defw l57150_fin,57150		;baf8   57150
	defb 082h,04ah,031h,0efh,011h,0d9h,046h,04dh,03ah	;bafc   FORJ1=0TOFM:
	defb 08bh,042h,028h,04ah,031h,02ch,015h,029h,0f0h,012h,0f7h,042h,028h,04ah,031h,02ch,01ah,029h,0f0h,0eeh,012h,0dah	;bb05   IFB(J1,4)<1ORB(J1,9)<>1THEN
	defb 00eh,066h,0dfh	;bb1b   57190
	defb 000h
l57150_fin:
l57160:	defw l57160_fin,57160		;bb1f   57160
	defb 08bh,042h,028h,04ah,031h,02ch,016h,029h,0f0h,04bh,058h,020h,0f7h,042h,028h,04ah,031h,02ch,016h,029h,0eeh,04bh,058h,0f1h	;bb23   IFB(J1,5)<KX ORB(J1,5)>KX+8ORB(J1,6)<KY ORB(J1,6)>KY+8THEN
	defb 019h,0f7h,042h,028h,04ah,031h,02ch,017h,029h,0f0h,04bh,059h,020h,0f7h,042h,028h,04ah,031h,02ch,017h,029h,0eeh,04bh,059h	;bb3b
	defb 0f1h,019h,0dah	;bb53
	defb 00eh,066h,0dfh	;bb56   57190
	defb 000h
l57160_fin:
l57170:	defw l57170_fin,57170		;bb5a   57170
	defb 0c2h,028h,028h,042h,028h,04ah,031h,02ch,016h,029h,0f2h,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f2h,012h,029h,0f3h,00fh	;bb5e   PSET((B(J1,5)-(HX-1)*3-1)*16+48,(B(J1,6)-(HY-1)*3-1)*12+27),0:
	defb 010h,0f1h,00fh,030h,02ch,028h,042h,028h,04ah,031h,02ch,017h,029h,0f2h,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f2h,012h	;bb76
	defb 029h,0f3h,00fh,00ch,0f1h,00fh,01bh,029h,02ch,011h,03ah	;bb8e
	defb 091h,020h,023h,012h,02ch,022h,02ah,022h	;bb99   PRINT #1,"*"
	defb 000h
l57170_fin:
l57190:	defw l57190_fin,57190		;bba2   57190
	defb 083h	;bba6   NEXT
	defb 000h
l57190_fin:
l57200:	defw l57200_fin,57200		;bba8   57200
	defb 08eh	;bbac   RETURN
	defb 000h
l57200_fin:

; LA AYUDA (tecla /): los puntos blancos de los propios en el plano
l58000:	defw l58000_fin,58000		;bbae   58000
	defb 0c2h,028h,00fh,0d8h,02ch,00fh,020h,029h,03ah	;bbb2   PSET(216,32):
	defb 091h,023h,012h,02ch,022h,048h,065h,06ch,070h,020h,04dh,06fh,064h,065h,020h,021h,022h	;bbbb   PRINT#1,"Help Mode !"
	defb 000h
l58000_fin:
;     Modo de ayuda!
l58010:	defw l58010_fin,58010		;bbcd   58010
	defb 082h,04ch,04fh,0efh,011h,0d9h,00fh,00bh,03ah	;bbd1   FORLO=0TO11:
	defb 08bh,041h,028h,04ch,04fh,02ch,015h,029h,0f0h,012h,0dah	;bbda   IFA(LO,4)<1THEN
	defb 00eh,0c2h,0e2h	;bbe5   58050
	defb 000h
l58010_fin:
l58020:	defw l58020_fin,58020		;bbe9   58020
	defb 04ch,058h,0efh,041h,028h,04ch,04fh,02ch,016h,029h,03ah	;bbed   LX=A(LO,5):
	defb 04ch,059h,0efh,041h,028h,04ch,04fh,02ch,017h,029h	;bbf8   LY=A(LO,6)
	defb 000h
l58020_fin:
l58030:	defw l58030_fin,58030		;bc03   58030
	defb 04ch,043h,0efh,018h,03ah	;bc07   LC=7:
	defb 08dh,00eh,0e8h,0e4h	;bc0c   GOSUB58600
	defb 000h
l58030_fin:
l58050:	defw l58050_fin,58050		;bc11   58050
	defb 083h,03ah	;bc15   NEXT:
	defb 08bh,045h,046h,0efh,012h,0dah	;bc17   IFEF=1THEN
	defb 08eh	;bc1d   RETURN
	defb 000h
l58050_fin:

; Con trampas, tambien los de todos los enemigos, en azul
l58060:	defw l58060_fin,58060		;bc1f   58060
	defb 08bh,046h,046h,0efh,011h,0dah	;bc23   IFFF=0THEN
	defb 00eh,030h,0e3h	;bc29   58160
	defb 000h
l58060_fin:
l58100:	defw l58100_fin,58100		;bc2d   58100
	defb 082h,04ch,04fh,0efh,011h,0d9h,046h,04dh,03ah	;bc31   FORLO=0TOFM:
	defb 08bh,042h,028h,04ch,04fh,02ch,015h,029h,0f0h,012h,0dah	;bc3a   IFB(LO,4)<1THEN
	defb 00eh,026h,0e3h	;bc45   58150
	defb 000h
l58100_fin:
l58110:	defw l58110_fin,58110		;bc49   58110
	defb 04ch,058h,0efh,042h,028h,04ch,04fh,02ch,016h,029h,03ah	;bc4d   LX=B(LO,5):
	defb 04ch,059h,0efh,042h,028h,04ch,04fh,02ch,017h,029h	;bc58   LY=B(LO,6)
	defb 000h
l58110_fin:
l58120:	defw l58120_fin,58120		;bc63   58120
	defb 04ch,043h,0efh,012h,03ah	;bc67   LC=1:
	defb 08dh,00eh,0e8h,0e4h	;bc6c   GOSUB58600
	defb 000h
l58120_fin:
l58150:	defw l58150_fin,58150		;bc71   58150
	defb 083h	;bc75   NEXT
	defb 000h
l58150_fin:

; Las letras de la A a la L hacen parpadear a ese peloton; RETURN sale
l58160:	defw l58160_fin,58160		;bc77   58160
	defb 0c2h,028h,00fh,0d8h,02ch,00fh,020h,029h,03ah	;bc7b   PSET(216,32):
	defb 091h,023h,012h,02ch,022h,048h,069h,074h,020h,052h,065h,074h,020h,04bh,065h,079h,021h,022h	;bc84   PRINT#1,"Hit Ret Key!"
	defb 000h
l58160_fin:
;     Pulsa RETURN!
l58165:	defw l58165_fin,58165		;bc97   58165
	defb 04fh,04fh,0efh,0f2h,012h,03ah	;bc9b   OO=-1:
	defb 082h,04fh,049h,0efh,00fh,00bh,0d9h,011h,0dch,0f2h,012h,03ah	;bca1   FOROI=11TO0STEP-1:
	defb 08bh,041h,028h,04fh,049h,02ch,015h,029h,0eeh,011h,0dah	;bcad   IFA(OI,4)>0THEN
	defb 04fh,04fh,0efh,04fh,049h	;bcb8   OO=OI
	defb 000h
l58165_fin:
l58166:	defw l58166_fin,58166		;bcbe   58166
	defb 083h,03ah	;bcc2   NEXT:
	defb 08bh,04fh,04fh,0efh,0f2h,012h,0dah	;bcc4   IFOO=-1THEN
	defb 08eh	;bccb   RETURN
	defb 000h
l58166_fin:
l58170:	defw l58170_fin,58170		;bccd   58170
	defb 04ah,024h,0efh,0ech	;bcd1   J$=INKEY$
	defb 000h
l58170_fin:
l58180:	defw l58180_fin,58180		;bcd6   58180
	defb 08bh,04ah,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah	;bcda   IFJ$=CHR$(13)THEN
	defb 00eh,0b2h,0e3h	;bce5   58290
	defb 000h
l58180_fin:
l58190:	defw l58190_fin,58190		;bce9   58190
	defb 08bh,04ah,024h,0eeh,022h,040h,022h,0f6h,04ah,024h,0f0h,022h,04dh,022h,0dah	;bced   IFJ$>"@"ANDJ$<"M"THEN
	defb 08bh,041h,028h,0ffh,095h,028h,04ah,024h,029h,0f2h,00fh,041h,02ch,015h,029h,0eeh,011h,0dah	;bcfc   IFA(ASC(J$)-65,4)>0THEN
	defb 04fh,04fh,0efh,0ffh,095h,028h,04ah,024h,029h,0f2h,00fh,041h	;bd0e   OO=ASC(J$)-65
	defb 000h
l58190_fin:
l58200:	defw l58200_fin,58200		;bd1b   58200
	defb 08bh,04ah,024h,0eeh,0ffh,096h,028h,00fh,060h,029h,0f6h,04ah,024h,0f0h,022h,06dh,022h,0dah	;bd1f   IFJ$>CHR$(96)ANDJ$<"m"THEN
	defb 08bh,041h,028h,0ffh,095h,028h,04ah,024h,029h,0f2h,00fh,061h,02ch,015h,029h,0eeh,011h,0dah	;bd31   IFA(ASC(J$)-97,4)>0THEN
	defb 04fh,04fh,0efh,0ffh,095h,028h,04ah,024h,029h,0f2h,00fh,061h	;bd43   OO=ASC(J$)-97
	defb 000h
l58200_fin:
l58205:	defw l58205_fin,58205		;bd50   58205
	defb 0c2h,028h,00fh,0fah,02ch,04fh,04fh,0f3h,019h,0f1h,00fh,060h,029h,03ah	;bd54   PSET(250,OO*8+96):
	defb 091h,023h,012h,02ch,022h,020h,022h	;bd62   PRINT#1," "
	defb 000h
l58205_fin:
l58210:	defw l58210_fin,58210		;bd6a   58210
	defb 04fh,058h,0efh,041h,028h,04fh,04fh,02ch,016h,029h,03ah	;bd6e   OX=A(OO,5):
	defb 04fh,059h,0efh,041h,028h,04fh,04fh,02ch,017h,029h	;bd79   OY=A(OO,6)
	defb 000h
l58210_fin:
l58220:	defw l58220_fin,58220		;bd84   58220
	defb 04fh,043h,0efh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,04fh,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,04fh,058h,0f2h,012h	;bd88   OC=VPEEK(&HF000+(OY-1)*36+OX-1):
	defb 029h,03ah	;bda0
	defb 08bh,04fh,043h,0efh,012h,0dah	;bda2   IFOC=1THEN
	defb 04fh,043h,0efh,011h	;bda8   OC=0
	defb 000h
l58220_fin:
l58230:	defw l58230_fin,58230		;bdad   58230
	defb 04fh,058h,0efh,028h,028h,04fh,058h,0f2h,012h,029h,0fch,014h,029h,0f3h,00fh,00ah,0f1h,028h,028h,04fh,058h,0f2h,012h,029h	;bdb1   OX=((OX-1)\3)*10+((OX-1)MOD3)*3+329
	defb 0fbh,014h,029h,0f3h,014h,0f1h,01ch,049h,001h	;bdc9
	defb 000h
l58230_fin:
l58240:	defw l58240_fin,58240		;bdd3   58240
	defb 04fh,059h,0efh,028h,028h,04fh,059h,0f2h,012h,029h,0fch,014h,029h,0f3h,018h,0f1h,028h,028h,04fh,059h,0f2h,012h,029h,0fbh	;bdd7   OY=((OY-1)\3)*7+((OY-1)MOD3)*2+1
	defb 014h,029h,0f3h,013h,0f1h,012h	;bdef
	defb 000h
l58240_fin:
l58250:	defw l58250_fin,58250		;bdf6   58250
	defb 0afh,028h,04fh,058h,02ch,04fh,059h,029h,0f2h,028h,04fh,058h,0f1h,013h,02ch,04fh,059h,0f1h,012h,029h,02ch,043h,043h,028h	;bdfa   LINE(OX,OY)-(OX+2,OY+1),CC(OC),BF
	defb 04fh,043h,029h,02ch,042h,046h	;be12
	defb 000h
l58250_fin:
l58255:	defw l58255_fin,58255		;be19   58255
	defb 082h,04fh,049h,0efh,011h,0d9h,00fh,00fh,03ah	;be1d   FOROI=0TO15:
	defb 083h	;be26   NEXT
	defb 000h
l58255_fin:
l58257:	defw l58257_fin,58257		;be28   58257
	defb 0c2h,028h,00fh,0fah,02ch,04fh,04fh,0f3h,019h,0f1h,00fh,060h,029h,03ah	;be2c   PSET(250,OO*8+96):
	defb 091h,023h,012h,02ch,0ffh,096h,028h,04fh,04fh,0f1h,00fh,041h,029h,03bh	;be3a   PRINT#1,CHR$(OO+65);
	defb 000h
l58257_fin:
l58260:	defw l58260_fin,58260		;be49   58260
	defb 0afh,028h,04fh,058h,02ch,04fh,059h,029h,0f2h,028h,04fh,058h,0f1h,013h,02ch,04fh,059h,0f1h,012h,029h,02ch,00fh,00fh,02ch	;be4d   LINE(OX,OY)-(OX+2,OY+1),15,BF
	defb 042h,046h	;be65
	defb 000h
l58260_fin:
l58270:	defw l58270_fin,58270		;be68   58270
	defb 089h,00eh,03ah,0e3h	;be6c   GOTO58170
	defb 000h
l58270_fin:

; Se quitan los enemigos que no se habian visto
l58290:	defw l58290_fin,58290		;be71   58290
	defb 0c2h,028h,00fh,0d8h,02ch,00fh,020h,029h,03ah	;be75   PSET(216,32):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,00ch,029h,03bh,03ah	;be7e   PRINT#1,SPACE$(12);:
	defb 08bh,046h,046h,0efh,011h,0dah	;be8a   IFFF=0THEN
	defb 00eh,0f8h,0e3h	;be90   58360
	defb 000h
l58290_fin:
l58300:	defw l58300_fin,58300		;be94   58300
	defb 082h,04ch,04fh,0efh,011h,0d9h,046h,04dh,03ah	;be98   FORLO=0TOFM:
	defb 08bh,042h,028h,04ch,04fh,02ch,015h,029h,0f0h,012h,0f7h,042h,028h,04ch,04fh,02ch,01ah,029h,0efh,012h,0dah	;bea1   IFB(LO,4)<1ORB(LO,9)=1THEN
	defb 00eh,0eeh,0e3h	;beb6   58350
	defb 000h
l58300_fin:
l58310:	defw l58310_fin,58310		;beba   58310
	defb 04ch,058h,0efh,042h,028h,04ch,04fh,02ch,016h,029h,03ah	;bebe   LX=B(LO,5):
	defb 04ch,059h,0efh,042h,028h,04ch,04fh,02ch,017h,029h	;bec9   LY=B(LO,6)
	defb 000h
l58310_fin:
l58320:	defw l58320_fin,58320		;bed4   58320
	defb 08dh,00eh,084h,0e4h	;bed8   GOSUB58500
	defb 000h
l58320_fin:
l58350:	defw l58350_fin,58350		;bedd   58350
	defb 083h	;bee1   NEXT
	defb 000h
l58350_fin:
l58360:	defw l58360_fin,58360		;bee3   58360
	defb 08dh,00eh,078h,0e6h,03ah	;bee7   GOSUB59000:
	defb 08eh	;beec   RETURN
	defb 000h
l58360_fin:

; Un punto (tres por dos) del plano, del color del terreno o del que diga LC
l58500:	defw l58500_fin,58500		;beee   58500
	defb 04ch,043h,0efh,042h,043h,028h,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,04ch,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,04ch	;bef2   LC=BC(VPEEK(&HF000+(LY-1)*36+LX-1))
	defb 058h,0f2h,012h,029h,029h	;bf0a
	defb 000h
l58500_fin:
l58600:	defw l58600_fin,58600		;bf10   58600
	defb 04ch,058h,0efh,028h,028h,04ch,058h,0f2h,012h,029h,0fch,014h,029h,0f3h,00fh,00ah,0f1h,028h,028h,04ch,058h,0f2h,012h,029h	;bf14   LX=((LX-1)\3)*10+((LX-1)MOD3)*3+329
	defb 0fbh,014h,029h,0f3h,014h,0f1h,01ch,049h,001h	;bf2c
	defb 000h
l58600_fin:
l58610:	defw l58610_fin,58610		;bf36   58610
	defb 04ch,059h,0efh,028h,028h,04ch,059h,0f2h,012h,029h,0fch,014h,029h,0f3h,018h,0f1h,028h,028h,04ch,059h,0f2h,012h,029h,0fbh	;bf3a   LY=((LY-1)\3)*7+((LY-1)MOD3)*2+1
	defb 014h,029h,0f3h,013h,0f1h,012h	;bf52
	defb 000h
l58610_fin:
l58620:	defw l58620_fin,58620		;bf59   58620
	defb 0afh,028h,04ch,058h,02ch,04ch,059h,029h,0f2h,028h,04ch,058h,0f1h,013h,02ch,04ch,059h,0f1h,012h,029h,02ch,043h,043h,028h	;bf5d   LINE(LX,LY)-(LX+2,LY+1),CC(LC),BF
	defb 04ch,043h,029h,02ch,042h,046h	;bf75
	defb 000h
l58620_fin:
l58690:	defw l58690_fin,58690		;bf7c   58690
	defb 08eh	;bf80   RETURN
	defb 000h
l58690_fin:

; El turno y los puntos
l59000:	defw l59000_fin,59000		;bf82   59000
	defb 0c2h,028h,00fh,0d8h,02ch,00fh,020h,029h,03ah	;bf86   PSET(216,32):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,00ch,029h,03bh	;bf8f   PRINT#1,SPACE$(12);
	defb 000h
l59000_fin:
l59010:	defw l59010_fin,59010		;bf9b   59010
	defb 0c2h,028h,00fh,0d8h,02ch,00fh,020h,029h,03ah	;bf9f   PSET(216,32):
	defb 091h,023h,012h,02ch,0e4h,022h,020h,054h,075h,072h,06eh,020h,023h,023h,023h,022h,03bh,054h,055h	;bfa8   PRINT#1,USING" Turn ###";TU
	defb 000h
l59010_fin:
;     Turno ###
l59020:	defw l59020_fin,59020		;bfbc   59020
	defb 08eh	;bfc0   RETURN
	defb 000h
l59020_fin:
l59100:	defw l59100_fin,59100		;bfc2   59100
	defb 0c2h,028h,00fh,0d8h,02ch,00fh,048h,029h,03ah	;bfc6   PSET(216,72):
	defb 091h,023h,012h,02ch,0ffh,099h,028h,00fh,00ch,029h,03bh	;bfcf   PRINT#1,SPACE$(12);
	defb 000h
l59100_fin:
l59110:	defw l59110_fin,59110		;bfdb   59110
	defb 0c2h,028h,00fh,0d8h,02ch,00fh,048h,029h,03ah	;bfdf   PSET(216,72):
	defb 091h,023h,012h,02ch,0e4h,022h,050h,06fh,069h,06eh,074h,020h,023h,023h,023h,020h,022h,03bh,04dh,050h	;bfe8   PRINT#1,USING"Point ### ";MP
	defb 000h
l59110_fin:
;     Puntos ###
l59120:	defw l59120_fin,59120		;bffd   59120
	defb 08eh	;c001   RETURN
	defb 000h
l59120_fin:

; La lista: borra la letra del que ha acabado, y pone sus cargas o su casilla
l59200:	defw l59200_fin,59200		;c003   59200
	defb 08bh,041h,028h,044h,055h,02ch,019h,029h,0f0h,013h,0dah	;c007   IFA(DU,8)<2THEN
	defb 08eh	;c012   RETURN
	defb 000h
l59200_fin:
l59210:	defw l59210_fin,59210		;c014   59210
	defb 0c2h,028h,00fh,0fah,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;c018   PSET(250,DU*8+96):
	defb 091h,023h,012h,02ch,022h,020h,022h,03ah	;c026   PRINT#1," ":
	defb 08eh	;c02e   RETURN
	defb 000h
l59210_fin:
l59220:	defw l59220_fin,59220		;c030   59220   (no se llega nunca)
	defb 08eh	;c034   RETURN
	defb 000h
l59220_fin:
l59300:	defw l59300_fin,59300		;c036   59300
	defb 0c2h,028h,01ch,0a2h,001h,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h	;c03a   PSET(418,DU*8+96)
	defb 000h
l59300_fin:
l59310:	defw l59310_fin,59310		;c049   59310
	defb 091h,023h,012h,02ch,0e4h,022h,03ah,023h,023h,022h,03bh,041h,028h,044h,055h,02ch,012h,029h,03ah	;c04d   PRINT#1,USING":##";A(DU,1):
	defb 08eh	;c060   RETURN
	defb 000h
l59310_fin:
l59400:	defw l59400_fin,59400		;c062   59400
	defb 0c2h,028h,01ch,05ah,001h,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;c066   PSET(346,DU*8+96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,0b0h,023h,023h,022h,03bh,041h,028h,044h,055h,02ch,016h,029h,02ch,041h,028h,044h	;c075   PRINT#1,USING"##ー##";A(DU,5),A(DU,6):
	defb 055h,02ch,017h,029h,03ah	;c08d
	defb 08eh	;c092   RETURN
	defb 000h
l59400_fin:

; Mueve la ventana sin salirse del mapa
l59900:	defw l59900_fin,59900		;c094   59900
	defb 08bh,048h,058h,0f0h,012h,0dah	;c098   IFHX<1THEN
	defb 048h,058h,0efh,012h	;c09e   HX=1
	defb 000h
l59900_fin:
l59910:	defw l59910_fin,59910		;c0a3   59910
	defb 08bh,048h,059h,0f0h,012h,0dah	;c0a7   IFHY<1THEN
	defb 048h,059h,0efh,012h	;c0ad   HY=1
	defb 000h
l59910_fin:
l59920:	defw l59920_fin,59920		;c0b2   59920
	defb 08bh,048h,058h,0eeh,00fh,00ah,0dah	;c0b6   IFHX>10THEN
	defb 048h,058h,0efh,00fh,00ah	;c0bd   HX=10
	defb 000h
l59920_fin:
l59930:	defw l59930_fin,59930		;c0c3   59930
	defb 08bh,048h,059h,0eeh,00fh,00ah,0dah	;c0c7   IFHY>10THEN
	defb 048h,059h,0efh,00fh,00ah	;c0ce   HY=10
	defb 000h
l59930_fin:
l59935:	defw l59935_fin,59935		;c0d4   59935
	defb 04bh,058h,0efh,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f1h,012h,03ah	;c0d8   KX=(HX-1)*3+1:
	defb 04bh,059h,0efh,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f1h,012h	;c0e6   KY=(HY-1)*3+1
	defb 000h
l59935_fin:
l59940:	defw l59940_fin,59940		;c0f4   59940
	defb 08dh,00eh,0a8h,0deh	;c0f8   GOSUB57000
	defb 000h
l59940_fin:
l59950:	defw l59950_fin,59950		;c0fd   59950
	defb 049h,058h,0efh,048h,058h,03ah	;c101   IX=HX:
	defb 049h,059h,0efh,048h,059h	;c107   IY=HY
	defb 000h
l59950_fin:
l59960:	defw l59960_fin,59960		;c10d   59960
	defb 08eh	;c111   RETURN
	defb 000h
l59960_fin:

; La letra de un peloton propio, en el plano y en la ventana
l60000:	defw l60000_fin,60000		;c113   60000
	defb 047h,024h,0efh,0ffh,096h,028h,00fh,041h,0f1h,047h,047h,029h	;c117   G$=CHR$(65+GG)
	defb 000h
l60000_fin:
l60010:	defw l60010_fin,60010		;c124   60010
	defb 04ch,058h,0efh,041h,028h,047h,047h,02ch,016h,029h,03ah	;c128   LX=A(GG,5):
	defb 04ch,059h,0efh,041h,028h,047h,047h,02ch,017h,029h,03ah	;c133   LY=A(GG,6):
	defb 04ch,043h,0efh,018h,03ah	;c13e   LC=7:
	defb 08dh,00eh,0e8h,0e4h	;c143   GOSUB58600
	defb 000h
l60010_fin:
l60050:	defw l60050_fin,60050		;c148   60050
	defb 08bh,041h,028h,047h,047h,02ch,016h,029h,0f0h,04bh,058h,020h,0f7h,041h,028h,047h,047h,02ch,016h,029h,0eeh,04bh,058h,0f1h	;c14c   IFA(GG,5)<KX ORA(GG,5)>KX+8ORA(GG,6)<KY ORA(GG,6)>KY+8THEN
	defb 019h,0f7h,041h,028h,047h,047h,02ch,017h,029h,0f0h,04bh,059h,020h,0f7h,041h,028h,047h,047h,02ch,017h,029h,0eeh,04bh,059h	;c164
	defb 0f1h,019h,0dah	;c17c
	defb 00eh,0bah,0eah	;c17f   60090
	defb 000h
l60050_fin:
l60060:	defw l60060_fin,60060		;c183   60060
	defb 0c2h,028h,028h,041h,028h,047h,047h,02ch,016h,029h,0f2h,028h,048h,058h,0f2h,012h,029h,0f3h,014h,0f2h,012h,029h,0f3h,00fh	;c187   PSET((A(GG,5)-(HX-1)*3-1)*16+56,(A(GG,6)-(HY-1)*3-1)*12+31),0:
	defb 010h,0f1h,00fh,038h,02ch,028h,041h,028h,047h,047h,02ch,017h,029h,0f2h,028h,048h,059h,0f2h,012h,029h,0f3h,014h,0f2h,012h	;c19f
	defb 029h,0f3h,00fh,00ch,0f1h,00fh,01fh,029h,02ch,011h,03ah	;c1b7
	defb 091h,023h,012h,02ch,047h,024h	;c1c2   PRINT#1,G$
	defb 000h
l60060_fin:
l60090:	defw l60090_fin,60090		;c1c9   60090
	defb 08eh	;c1cd   RETURN
	defb 000h
l60090_fin:

; Bajas en un peloton propio: queda clavado y sin orden
l60100:	defw l60100_fin,60100		;c1cf   60100
	defb 041h,028h,047h,047h,02ch,015h,029h,0efh,041h,028h,047h,047h,02ch,015h,029h,0f2h,047h,031h,03ah	;c1d3   A(GG,4)=A(GG,4)-G1:
	defb 0c2h,028h,01ch,092h,001h,02ch,047h,047h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;c1e6   PSET(402,GG*8+96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,022h,03bh,041h,028h,047h,047h,02ch,015h,029h,03ah	;c1f5   PRINT#1,USING"#";A(GG,4):
	defb 041h,028h,047h,047h,02ch,013h,029h,0efh,012h,03ah	;c206   A(GG,2)=1:
	defb 041h,028h,047h,047h,02ch,014h,029h,0efh,011h	;c210   A(GG,3)=0
	defb 000h
l60100_fin:
l60110:	defw l60110_fin,60110		;c21a   60110
	defb 0c2h,028h,01ch,0bah,001h,02ch,047h,047h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;c21e   PSET(442,GG*8+96):
	defb 091h,023h,012h,02ch,022h,0b8h,0b7h,0deh,0c2h,0deh,0b9h,022h,03bh	;c22d   PRINT#1,"クキ゛ツ゛ケ";
	defb 000h
l60110_fin:
;     Clavado
l60140:	defw l60140_fin,60140		;c23b   60140
	defb 08eh	;c23f   RETURN
	defb 000h
l60140_fin:

; Quita a un peloton de su casilla
l60150:	defw l60150_fin,60150		;c241   60150
	defb 04ch,058h,0efh,041h,028h,047h,047h,02ch,016h,029h,03ah	;c245   LX=A(GG,5):
	defb 04ch,059h,0efh,041h,028h,047h,047h,02ch,017h,029h,03ah	;c250   LY=A(GG,6):
	defb 08dh,00eh,084h,0e4h	;c25b   GOSUB58500
	defb 000h
l60150_fin:
l60180:	defw l60180_fin,60180		;c260   60180
	defb 047h,024h,0efh,022h,020h,022h,03ah	;c264   G$=" ":
	defb 089h,00eh,092h,0eah	;c26b   GOTO60050
	defb 000h
l60180_fin:

; Las minas: de uno a tres hombres. No se gastan: la misma vuelve a estallar
l60200:	defw l60200_fin,60200		;c270   60200
	defb 049h,031h,0efh,011h,03ah	;c274   I1=0:
	defb 082h,049h,030h,0efh,011h,0d9h,00fh,00ch,03ah	;c279   FORI0=0TO12:
	defb 08bh,041h,028h,04dh,02ch,016h,029h,0efh,046h,028h,049h,030h,02ch,011h,029h,0f6h,041h,028h,04dh,02ch,017h,029h,0efh,046h	;c282   IFA(M,5)=F(I0,0)ANDA(M,6)=F(I0,1)THEN
	defb 028h,049h,030h,02ch,012h,029h,0dah	;c29a
	defb 049h,031h,0efh,012h	;c2a1   I1=1
	defb 000h
l60200_fin:
l60210:	defw l60210_fin,60210		;c2a6   60210
	defb 083h,03ah	;c2aa   NEXT:
	defb 08bh,049h,031h,0efh,011h,0dah	;c2ac   IFI1=0THEN
	defb 08eh	;c2b2   RETURN
	defb 000h
l60210_fin:
l60220:	defw l60220_fin,60220		;c2b4   60220
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;c2b8   PSET(16,172):
	defb 091h,023h,012h,02ch,022h,0bch,0deh,0d7h,0b2h,0c0h,0deh,021h,022h,03bh	;c2c1   PRINT#1,"シ゛ライタ゛!";
	defb 000h
l60220_fin:
;     Una mina!
l60230:	defw l60230_fin,60230		;c2d0   60230
	defb 047h,031h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h,03ah	;c2d4   G1=INT(RND(1)*3+1):
	defb 08bh,047h,031h,0eeh,0efh,041h,028h,04dh,02ch,015h,029h,0dah	;c2e5   IFG1>=A(M,4)THEN
	defb 091h,023h,012h,02ch,022h,020h,0beh,0deh,0ddh,0d2h,0c2h,021h,022h,03bh,03ah	;c2f1   PRINT#1," セ゛ンメツ!";:
	defb 049h,034h,0efh,04dh,03ah	;c300   I4=M:
	defb 08dh,00eh,02ch,0c9h,03ah	;c305   GOSUB51500:
	defb 08dh,00eh,014h,0cdh,03ah	;c30a   GOSUB52500:
	defb 08dh,00eh,038h,0c7h,03ah	;c30f   GOSUB51000:
	defb 08eh	;c314   RETURN
	defb 000h
l60230_fin:
;     Aniquilado!
l60240:	defw l60240_fin,60240		;c316   60240
	defb 091h,023h,012h,02ch,047h,031h,03bh,022h,0d2h,0b2h,020h,0cbh,0b6h,0deh,0b2h,021h,022h,03bh,03ah	;c31a   PRINT#1,G1;"メイ ヒカ゛イ!";:
	defb 047h,047h,0efh,04dh,03ah	;c32d   GG=M:
	defb 08dh,00eh,0c4h,0eah,03ah	;c332   GOSUB60100:
	defb 08dh,00eh,014h,0cdh,03ah	;c337   GOSUB52500:
	defb 08dh,00eh,038h,0c7h,03ah	;c33c   GOSUB51000:
	defb 08eh	;c341   RETURN
	defb 000h
l60240_fin:
;     bajas

; Un enemigo a la vista
l60400:	defw l60400_fin,60400		;c343   60400
	defb 042h,028h,047h,047h,02ch,01ah,029h,0efh,012h	;c347   B(GG,9)=1
	defb 000h
l60400_fin:
l60410:	defw l60410_fin,60410		;c351   60410
	defb 04ch,058h,0efh,042h,028h,047h,047h,02ch,016h,029h,03ah	;c355   LX=B(GG,5):
	defb 04ch,059h,0efh,042h,028h,047h,047h,02ch,017h,029h,03ah	;c360   LY=B(GG,6):
	defb 04ch,043h,0efh,012h,03ah	;c36b   LC=1:
	defb 08dh,00eh,0e8h,0e4h	;c370   GOSUB58600
	defb 000h
l60410_fin:
l60490:	defw l60490_fin,60490		;c375   60490
	defb 08eh	;c379   RETURN
	defb 000h
l60490_fin:

; Un peloton enemigo deshecho
l60500:	defw l60500_fin,60500		;c37b   60500
	defb 045h,028h,047h,047h,029h,0efh,011h,03ah	;c37f   E(GG)=0:
	defb 049h,035h,0efh,049h,035h,0f1h,012h	;c387   I5=I5+1
	defb 000h
l60500_fin:
l60510:	defw l60510_fin,60510		;c38f   60510
	defb 04ch,058h,0efh,042h,028h,047h,047h,02ch,016h,029h,03ah	;c393   LX=B(GG,5):
	defb 04ch,059h,0efh,042h,028h,047h,047h,02ch,017h,029h,03ah	;c39e   LY=B(GG,6):
	defb 08dh,00eh,084h,0e4h	;c3a9   GOSUB58500
	defb 000h
l60510_fin:
l60520:	defw l60520_fin,60520		;c3ae   60520
	defb 082h,047h,031h,0efh,011h,0d9h,01ah,03ah	;c3b2   FORG1=0TO9:
	defb 042h,028h,047h,047h,02ch,047h,031h,029h,0efh,011h,03ah	;c3ba   B(GG,G1)=0:
	defb 083h,03ah	;c3c5   NEXT:
	defb 054h,050h,0efh,054h,050h,0f2h,013h	;c3c7   TP=TP-2
	defb 000h
l60520_fin:
l60590:	defw l60590_fin,60590		;c3cf   60590
	defb 08eh	;c3d3   RETURN
	defb 000h
l60590_fin:

; El mensaje del disparo
l60800:	defw l60800_fin,60800		;c3d5   60800
	defb 08dh,00eh,0b2h,0edh,03ah	;c3d9   GOSUB60850:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0ach,029h,03ah	;c3de   PSET(16,172):
	defb 091h,023h,012h,02ch,04ch,04dh,024h,03bh,03ah	;c3e7   PRINT#1,LM$;:
	defb 08dh,00eh,014h,0cdh,03ah	;c3f0   GOSUB52500:
	defb 08dh,00eh,0b2h,0edh,03ah	;c3f5   GOSUB60850:
	defb 08eh	;c3fa   RETURN
	defb 000h
l60800_fin:
l60850:	defw l60850_fin,60850		;c3fc   60850
	defb 0afh,028h,00fh,010h,02ch,00fh,0ach,029h,0f2h,028h,00fh,0f6h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h,03ah	;c400   LINE(16,172)-(246,211),1,BF:
	defb 08eh	;c416   RETURN
	defb 000h
l60850_fin:

; Borra la letra de la lista
l60900:	defw l60900_fin,60900		;c418   60900
	defb 0c2h,028h,00fh,0fah,02ch,044h,055h,0f3h,019h,0f1h,00fh,060h,029h,03ah	;c41c   PSET(250,DU*8+96):
	defb 091h,023h,012h,02ch,022h,020h,022h,03ah	;c42a   PRINT#1," ":
	defb 08eh	;c432   RETURN
	defb 000h
l60900_fin:

; Un error: al titulo. CTRL+STOP: nada
l61000:	defw l61000_fin,61000		;c434   61000
	defb 08ah,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h,022h	;c438   RUN "autoexec.bas"
	defb 000h
l61000_fin:
l61100:	defw l61100_fin,61100		;c449   61100
	defb 08eh	;c44d   RETURN
	defb 000h
l61100_fin:

; No hay mas lineas
	defw 00000h		;c44f
