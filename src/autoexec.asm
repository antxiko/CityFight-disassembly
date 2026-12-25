; City Fight (Pony, 1986) para MSX2: el titulo, la eleccion del mapa y el editor, 240 lineas
; Es el fichero AUTOEXEC.BAS. El mismo programa, solo en texto: src/autoexec.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A$()  los nombres de los mapas
;   AX    el cursor del editor: columna
;   AY    el cursor del editor: fila
;   B$    el nombre del fichero del mapa
;   BX    donde estaba el cursor: columna
;   BY    donde estaba el cursor: fila
;   C     el color de la raya de la cuadricula
;   C$    el numero del mapa, en letra; en el editor, el nombre del fichero
;   C()   el color de cada terreno
;   CC    el terreno de la casilla que se deja
;   D$    el nombre del mapa nuevo
;   DU    para gastar numeros al azar: no se lee
;   I     cuentas
;   I$    la tecla
;   JX    el punto del plano pequenio: X
;   JY    el punto del plano pequenio: Y
;   M     el mapa elegido, de 1 a 10
;   Q$    las dos cifras que se van tecleando
;   RO    cuantos mapas hay en el disco
;   S$    el numero del mapa nuevo, en letra
;   X     una columna
;   X()   el cuartel enemigo de cada mapa: columna
;   Y     una fila
;   Y()   el cuartel enemigo de cada mapa: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Reserva la memoria de 0xDD2E en adelante: ahi van las coordenadas y el numero del mapa, y el codigo maquina. CTRL+STOP no hace nada
l60:	defw l60_fin,60		;8001   60
	defb 092h,020h,01ch,058h,002h,02ch,00ch,02eh,0ddh,03ah	;8005   CLEAR 600,&HDD2E:
	defb 0bdh,020h,00fh,00fh,02ch,012h	;800f   COLOR 15,1
	defb 000h
l60_fin:
l65:	defw l65_fin,65		;8016   65
	defb 095h,020h,090h,020h,08dh,020h,00eh,048h,0eeh,03ah	;801a   ON STOP GOSUB 61000:
	defb 090h,020h,095h	;8024   STOP ON
	defb 000h
l65_fin:

; Los errores de disco van a la 50000
l70:	defw l70_fin,70		;8028   70
	defb 095h,020h,0a6h,020h,089h,020h,00eh,050h,0c3h	;802c   ON ERROR GOTO 50000
	defb 000h
l70_fin:

; Los nombres de los mapas (A$) y donde esta cada cuartel enemigo (X, Y); la pantalla grafica se abre para escribir en ella
l75:	defw l75_fin,75		;8036   75
	defb 086h,020h,041h,024h,028h,00fh,00ah,029h,02ch,058h,028h,00fh,00ah,029h,02ch,059h,028h,00fh,00ah,029h,02ch,043h,028h,016h	;803a   DIM A$(10),X(10),Y(10),C(5)
	defb 029h	;8052
	defb 000h
l75_fin:
l80:	defw l80_fin,80		;8054   80
	defb 0cdh,0b7h,0efh,013h	;8058   MAXFILES=2
	defb 000h
l80_fin:
l85:	defw l85_fin,85		;805d   85
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h	;8061   OPEN "GRP:" FOR OUTPUT AS #1
	defb 000h
l85_fin:

; El color de cada terreno en el plano pequenio: llano negro, bosque verde, rio celeste, carretera roja, edificio morado
l90:	defw l90_fin,90		;8075   90
	defb 043h,028h,012h,029h,0efh,012h,03ah	;8079   C(1)=1:
	defb 043h,028h,013h,029h,0efh,013h,03ah	;8080   C(2)=2:
	defb 043h,028h,014h,029h,0efh,018h,03ah	;8087   C(3)=7:
	defb 043h,028h,015h,029h,0efh,017h,03ah	;808e   C(4)=6:
	defb 043h,028h,016h,029h,0efh,00fh,00dh	;8095   C(5)=13
	defb 000h
l90_fin:

; El titulo: TITLE-1 se carga en la pagina 1 mientras se ve la 0; se ensenia, y mientras tanto TITLE-2 entra en la 0. Despues, 8.000 vueltas de espera; no se puede saltar
l100:	defw l100_fin,100		;809d   100
	defb 0c5h,020h,011h,03ah	;80a1   SCREEN 0:
	defb 09fh,03ah	;80a5   CLS:
	defb 0bdh,020h,00fh,00fh,02ch,012h	;80a7   COLOR 15,1
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80ae   110
	defb 0c5h,020h,018h	;80b2   SCREEN 7
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;80b6   120
	defb 0d2h,020h,050h,041h,047h,045h,020h,030h,02ch,012h	;80ba   SET PAGE 0,1
	defb 000h
l120_fin:
l130:	defw l130_fin,130		;80c5   130
	defb 0d6h,020h,022h,054h,049h,054h,04ch,045h,02dh,031h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,012h	;80c9   COPY "TITLE-1" TO (0,0),1
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;80df   140
	defb 0d2h,020h,050h,041h,047h,045h,020h,031h,02ch,011h	;80e3   SET PAGE 1,0
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;80ee   150
	defb 0d6h,020h,022h,054h,049h,054h,04ch,045h,02dh,032h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,011h	;80f2   COPY "TITLE-2" TO (0,0),0
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;8108   160
	defb 0d2h,020h,050h,041h,047h,045h,020h,030h,02ch,011h	;810c   SET PAGE 0,0
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;8117   170
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ch,040h,01fh,03ah	;811b   FOR I=0 TO 8000:
	defb 083h	;8127   NEXT
	defb 000h
l170_fin:

; El menu: 1, jugar un mapa del disco; 2, el editor
l200:	defw l200_fin,200		;8129   200
	defb 0c5h,020h,011h,03ah	;812d   SCREEN 0:
	defb 09fh,03ah	;8131   CLS:
	defb 0a0h,020h,00fh,050h	;8133   WIDTH 80
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8138   210
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ah,03ah	;813c   LOCATE 10,10:
	defb 091h,020h,022h,05bh,031h,05dh,020h,020h,04dh,041h,050h,020h,04ch,04fh,041h,044h,022h	;8144   PRINT "[1]  MAP LOAD"
	defb 000h
l210_fin:
;     [1] Cargar un mapa
l220:	defw l220_fin,220		;8156   220
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ch,03ah	;815a   LOCATE 10,12:
	defb 091h,020h,022h,05bh,032h,05dh,020h,020h,04dh,041h,050h,020h,04dh,041h,04bh,045h,022h	;8162   PRINT "[2]  MAP MAKE"
	defb 000h
l220_fin:
;     [2] Hacer un mapa
l230:	defw l230_fin,230		;8174   230
	defb 0d8h,020h,00fh,00eh,02ch,00fh,00eh,03ah	;8178   LOCATE 14,14:
	defb 091h,020h,022h,050h,075h,073h,068h,020h,05bh,031h,05dh,020h,06fh,072h,020h,05bh,032h,05dh,022h	;8180   PRINT "Push [1] or [2]"
	defb 000h
l230_fin:
;     Pulsa [1] o [2]
l240:	defw l240_fin,240		;8194   240
	defb 08dh,020h,00eh,040h,09ch	;8198   GOSUB 40000
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;819e   250
	defb 08bh,020h,049h,024h,0efh,022h,031h,022h,020h,0dah	;81a2   IF I$="1" THEN
	defb 020h,00eh,030h,075h	;81ac    30000
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;81b1   260
	defb 08bh,020h,049h,024h,0efh,022h,032h,022h,020h,0dah	;81b5   IF I$="2" THEN
	defb 020h,00eh,010h,027h	;81bf    10000
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;81c4   270
	defb 089h,020h,00eh,0f0h,000h	;81c8   GOTO 240
	defb 000h
l270_fin:

; El editor. Lee cuantos mapas hay (RO) y prueba a escribir en el disco. Con 1 a 9 mapas va derecho a dibujar
l10000:	defw l10000_fin,10000		;81ce   10000
	defb 08dh,020h,00eh,0c8h,0afh	;81d2   GOSUB 45000
	defb 000h
l10000_fin:
l10010:	defw l10010_fin,10010		;81d8   10010
	defb 08dh,020h,00eh,078h,0e6h	;81dc   GOSUB 59000
	defb 000h
l10010_fin:
l10020:	defw l10020_fin,10020		;81e2   10020
	defb 08bh,020h,052h,04fh,0eeh,011h,020h,0f6h,020h,052h,04fh,0f0h,00fh,00ah,020h,0dah	;81e6   IF RO>0 AND RO<10 THEN
	defb 020h,00eh,0f8h,02ah	;81f6    11000
	defb 000h
l10020_fin:

; Con diez mapas (o con ninguno) pide un disco recien formateado
l10030:	defw l10030_fin,10030		;81fb   10030
	defb 09fh,03ah	;81ff   CLS:
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ah,03ah	;8201   LOCATE 10,10:
	defb 091h,020h,022h,0bah,0c9h,020h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,020h,0c6h,0cah,020h,0bah,0dah,020h,0b2h,0bch,0deh,0aeh	;8209   PRINT "コノ テ゛ィスケット ニハ コレ イシ゛ョウ Map Data カ゛ ハイリマセン !"
	defb 0b3h,020h,04dh,061h,070h,020h,044h,061h,074h,061h,020h,0b6h,0deh,020h,0cah,0b2h,0d8h,0cfh,0beh,0ddh,020h,021h,022h	;8221
	defb 000h
l10030_fin:
;     En este disquete no caben mas mapas
l10040:	defw l10040_fin,10040		;8239   10040
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ch,03ah	;823d   LOCATE 10,12:
	defb 091h,020h,022h,046h,06fh,072h,06dh,061h,074h,020h,0a6h,020h,0bch,0c0h,020h,0b1h,0c0h,0d7h,0bch,0b2h,020h,0c3h,0deh,0a8h	;8245   PRINT "Format ヲ シタ アタラシイ テ゛ィスケット ヲ ヨウイ シテ"
	defb 0bdh,0b9h,0afh,0c4h,020h,0a6h,020h,0d6h,0b3h,0b2h,020h,0bch,0c3h,022h	;825d
	defb 000h
l10040_fin:
;     Prepara un disquete nuevo, formateado,
l10050:	defw l10050_fin,10050		;826c   10050
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00eh,03ah	;8270   LOCATE 10,14:
	defb 091h,020h,022h,044h,072h,069h,076h,065h,020h,05bh,041h,05dh,020h,0c6h,020h,0beh,0afh,0c4h,020h,0bch,0c0h,020h,0b1h,0c4h	;8278   PRINT "Drive [A] ニ セット シタ アト  Hit Return Key !"
	defb 020h,020h,048h,069h,074h,020h,052h,065h,074h,075h,072h,06eh,020h,04bh,065h,079h,020h,021h,022h	;8290
	defb 000h
l10050_fin:
;     metelo en la unidad A y pulsa RETURN
l10060:	defw l10060_fin,10060		;82a4   10060
	defb 08dh,020h,00eh,040h,09ch	;82a8   GOSUB 40000
	defb 000h
l10060_fin:
l10070:	defw l10070_fin,10070		;82ae   10070
	defb 08bh,020h,049h,024h,0f0h,0eeh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;82b2   IF I$<>CHR$(13) THEN
	defb 020h,00eh,04ch,027h	;82c0    10060
	defb 000h
l10070_fin:

; Si el disco ya tiene MAPTITLE, pregunta si se borra lo que hay
l10100:	defw l10100_fin,10100		;82c5   10100
	defb 095h,020h,0a6h,020h,089h,020h,00eh,03ch,028h	;82c9   ON ERROR GOTO 10300
	defb 000h
l10100_fin:
l10110:	defw l10110_fin,10110		;82d3   10110
	defb 0b0h,020h,022h,04dh,041h,050h,054h,049h,054h,04ch,045h,022h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h	;82d7   OPEN "MAPTITLE" FOR INPUT AS #2
	defb 000h
l10110_fin:
l10120:	defw l10120_fin,10120		;82ee   10120
	defb 0b4h,020h,023h,013h	;82f2   CLOSE #2
	defb 000h
l10120_fin:
l10130:	defw l10130_fin,10130		;82f7   10130
	defb 09fh,03ah	;82fb   CLS:
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ah,03ah	;82fd   LOCATE 10,10:
	defb 091h,020h,022h,0bah,0c9h,020h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,020h,0c6h,0cah,020h,0bdh,0c3h,0deh,0c6h,020h,044h,041h	;8305   PRINT "コノ テ゛ィスケット ニハ ステ゛ニ DATA カ゛ ハイッテイマス"
	defb 054h,041h,020h,0b6h,0deh,020h,0cah,0b2h,0afh,0c3h,0b2h,0cfh,0bdh,022h	;831d
	defb 000h
l10130_fin:
;     Este disquete ya tiene datos
l10140:	defw l10140_fin,10140		;832c   10140
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ch,03ah	;8330   LOCATE 10,12:
	defb 091h,020h,022h,0b9h,0bch,0c3h,020h,0b2h,0b2h,0c3h,0deh,0bdh,020h,0b6h,020h,03fh,020h,05bh,059h,05dh,020h,06fh,072h,020h	;8338   PRINT "ケシテ イイテ゛ス カ ? [Y] or [N]"
	defb 05bh,04eh,05dh,022h	;8350
	defb 000h
l10140_fin:
;     Se pueden borrar? [Y] si, [N] no
l10150:	defw l10150_fin,10150		;8355   10150
	defb 08dh,020h,00eh,040h,09ch	;8359   GOSUB 40000
	defb 000h
l10150_fin:
l10160:	defw l10160_fin,10160		;835f   10160
	defb 08bh,020h,049h,024h,0efh,022h,06eh,022h,020h,0f7h,020h,049h,024h,0efh,022h,04eh,022h,020h,0dah	;8363   IF I$="n" OR I$="N" THEN
	defb 020h,08ah	;8376    RUN
	defb 000h
l10160_fin:
l10170:	defw l10170_fin,10170		;8379   10170
	defb 08bh,020h,049h,024h,0efh,022h,059h,022h,020h,0f7h,020h,049h,024h,0efh,022h,079h,022h,020h,0dah	;837d   IF I$="Y" OR I$="y" THEN
	defb 020h,00eh,004h,029h	;8390    10500
	defb 000h
l10170_fin:
l10180:	defw l10180_fin,10180		;8395   10180
	defb 089h,020h,00eh,0a6h,027h	;8399   GOTO 10150
	defb 000h
l10180_fin:

; No lo tenia: se puede usar
l10300:	defw l10300_fin,10300		;839f   10300
	defb 0a7h,020h,00eh,004h,029h	;83a3   RESUME 10500
	defb 000h
l10300_fin:

; Escribe un MAPTITLE nuevo: cero mapas y diez huecos con el nombre a base de 20 arrobas y el cuartel en 0,0
l10500:	defw l10500_fin,10500		;83a9   10500
	defb 0b0h,020h,022h,04dh,041h,050h,054h,049h,054h,04ch,045h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,013h	;83ad   OPEN "MAPTITLE" FOR OUTPUT AS #2
	defb 000h
l10500_fin:
l10510:	defw l10510_fin,10510		;83c5   10510
	defb 091h,020h,023h,013h,02ch,011h	;83c9   PRINT #2,0
	defb 000h
l10510_fin:
l10520:	defw l10520_fin,10520		;83d0   10520
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah	;83d4   FOR I=1 TO 10
	defb 000h
l10520_fin:
l10530:	defw l10530_fin,10530		;83df   10530
	defb 091h,020h,023h,013h,02ch,0e3h,028h,00fh,014h,02ch,00fh,040h,029h	;83e3   PRINT #2,STRING$(20,64)
	defb 000h
l10530_fin:
l10540:	defw l10540_fin,10540		;83f1   10540
	defb 091h,020h,023h,013h,02ch,011h	;83f5   PRINT #2,0
	defb 000h
l10540_fin:
l10550:	defw l10550_fin,10550		;83fc   10550
	defb 091h,020h,023h,013h,02ch,011h	;8400   PRINT #2,0
	defb 000h
l10550_fin:
l10560:	defw l10560_fin,10560		;8407   10560
	defb 083h	;840b   NEXT
	defb 000h
l10560_fin:
l10570:	defw l10570_fin,10570		;840d   10570
	defb 0b4h,020h,023h,013h	;8411   CLOSE #2
	defb 000h
l10570_fin:

; SCREEN 7. Desde aqui un error de disco corta el programa: ya no hay nadie que lo recoja
l11000:	defw l11000_fin,11000		;8416   11000
	defb 0c5h,020h,018h,03ah	;841a   SCREEN 7:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h	;841e   ON ERROR GOTO 0
	defb 000h
l11000_fin:

; La leyenda de los cinco terrenos
l11100:	defw l11100_fin,11100		;8428   11100
	defb 0afh,020h,028h,01ch,048h,001h,02ch,00fh,064h,029h,0f2h,028h,01ch,04fh,001h,02ch,00fh,06bh,029h,02ch,015h,02ch,042h	;842c   LINE (328,100)-(335,107),4,B
	defb 000h
l11100_fin:
l11110:	defw l11110_fin,11110		;8444   11110
	defb 0c2h,020h,028h,01ch,058h,001h,02ch,00fh,064h,029h,03ah	;8448   PSET (344,100):
	defb 091h,020h,023h,012h,02ch,022h,05bh,031h,05dh,020h,0cdh,0b2h,0c1h,022h	;8453   PRINT #1,"[1] ヘイチ"
	defb 000h
l11110_fin:
;     [1] Llano
l11120:	defw l11120_fin,11120		;8462   11120
	defb 0afh,020h,028h,01ch,048h,001h,02ch,00fh,06eh,029h,0f2h,028h,01ch,04fh,001h,02ch,00fh,075h,029h,02ch,013h,02ch,042h,046h	;8466   LINE (328,110)-(335,117),2,BF
	defb 000h
l11120_fin:
l11130:	defw l11130_fin,11130		;847f   11130
	defb 0c2h,020h,028h,01ch,058h,001h,02ch,00fh,06eh,029h,03ah	;8483   PSET (344,110):
	defb 091h,020h,023h,012h,02ch,022h,05bh,032h,05dh,020h,0d3h,020h,0d8h,022h	;848e   PRINT #1,"[2] モ リ"
	defb 000h
l11130_fin:
;     [2] Bosque
l11140:	defw l11140_fin,11140		;849d   11140
	defb 0afh,020h,028h,01ch,048h,001h,02ch,00fh,078h,029h,0f2h,028h,01ch,04fh,001h,02ch,00fh,07fh,029h,02ch,018h,02ch,042h,046h	;84a1   LINE (328,120)-(335,127),7,BF
	defb 000h
l11140_fin:
l11150:	defw l11150_fin,11150		;84ba   11150
	defb 0c2h,020h,028h,01ch,058h,001h,02ch,00fh,078h,029h,03ah	;84be   PSET (344,120):
	defb 091h,020h,023h,012h,02ch,022h,05bh,033h,05dh,020h,0b6h,020h,0dch,022h	;84c9   PRINT #1,"[3] カ ワ"
	defb 000h
l11150_fin:
;     [3] Rio
l11160:	defw l11160_fin,11160		;84d8   11160
	defb 0afh,020h,028h,01ch,048h,001h,02ch,00fh,082h,029h,0f2h,028h,01ch,04fh,001h,02ch,00fh,089h,029h,02ch,017h,02ch,042h,046h	;84dc   LINE (328,130)-(335,137),6,BF
	defb 000h
l11160_fin:
l11170:	defw l11170_fin,11170		;84f5   11170
	defb 0c2h,020h,028h,01ch,058h,001h,02ch,00fh,082h,029h,03ah	;84f9   PSET (344,130):
	defb 091h,020h,023h,012h,02ch,022h,05bh,034h,05dh,020h,0c4h,0deh,0b3h,0dbh,022h	;8504   PRINT #1,"[4] ト゛ウロ"
	defb 000h
l11170_fin:
;     [4] Carretera
l11180:	defw l11180_fin,11180		;8514   11180
	defb 0afh,020h,028h,01ch,048h,001h,02ch,00fh,08ch,029h,0f2h,028h,01ch,04fh,001h,02ch,00fh,093h,029h,02ch,00fh,00dh,02ch,042h	;8518   LINE (328,140)-(335,147),13,BF
	defb 046h	;8530
	defb 000h
l11180_fin:
l11190:	defw l11190_fin,11190		;8532   11190
	defb 0c2h,020h,028h,01ch,058h,001h,02ch,00fh,08ch,029h,03ah	;8536   PSET (344,140):
	defb 091h,020h,023h,012h,02ch,022h,05bh,035h,05dh,020h,0c0h,0c3h,0d3h,0c9h,022h	;8541   PRINT #1,"[5] タテモノ"
	defb 000h
l11190_fin:
;     [5] Edificio

; Las dos cuadriculas: la grande de 36 x 36 casillas, para dibujar, y la pequenia, que sera el plano
l12000:	defw l12000_fin,12000		;8551   12000
	defb 082h,020h,058h,0efh,011h,020h,0d9h,020h,00fh,024h	;8555   FOR X=0 TO 36
	defb 000h
l12000_fin:
l12020:	defw l12020_fin,12020		;8560   12020
	defb 08bh,020h,058h,020h,0fbh,020h,014h,0efh,011h,020h,0dah	;8564   IF X MOD 3=0 THEN
	defb 020h,0afh,020h,028h,01ch,048h,001h,0f1h,028h,058h,020h,0fch,020h,014h,029h,0f3h,00fh,00ah,02ch,011h,029h,0f2h,028h,01ch	;856f    LINE (328+(X \ 3)*10,0)-(328+(X \ 3)*10,84),4:
	defb 048h,001h,0f1h,028h,058h,020h,0fch,020h,014h,029h,0f3h,00fh,00ah,02ch,00fh,054h,029h,02ch,015h,03ah	;8587
	defb 089h,020h,00eh,008h,02fh	;859b   GOTO 12040
	defb 000h
l12020_fin:
l12030:	defw l12030_fin,12030		;85a1   12030
	defb 0afh,020h,028h,00fh,014h,0f1h,058h,0f3h,019h,02ch,011h,029h,0f2h,028h,00fh,014h,0f1h,058h,0f3h,019h,02ch,00fh,0b4h,029h	;85a5   LINE (20+X*8,0)-(20+X*8,180),4
	defb 02ch,015h	;85bd
	defb 000h
l12030_fin:
l12040:	defw l12040_fin,12040		;85c0   12040
	defb 083h	;85c4   NEXT
	defb 000h
l12040_fin:
l12100:	defw l12100_fin,12100		;85c6   12100
	defb 082h,020h,059h,0efh,011h,020h,0d9h,020h,00fh,024h	;85ca   FOR Y=0 TO 36
	defb 000h
l12100_fin:
l12110:	defw l12110_fin,12110		;85d5   12110
	defb 043h,0efh,015h	;85d9   C=4
	defb 000h
l12110_fin:
l12120:	defw l12120_fin,12120		;85dd   12120
	defb 08bh,020h,059h,020h,0fbh,020h,014h,0efh,011h,020h,0dah	;85e1   IF Y MOD 3=0 THEN
	defb 020h,043h,0efh,00fh,00fh,03ah	;85ec    C=15:
	defb 0afh,020h,028h,01ch,048h,001h,02ch,028h,059h,020h,0fch,020h,014h,029h,0f3h,018h,029h,0f2h,028h,01ch,0c0h,001h,02ch,028h	;85f2   LINE (328,(Y \ 3)*7)-(448,(Y \ 3)*7),4
	defb 059h,020h,0fch,020h,014h,029h,0f3h,018h,029h,02ch,015h	;860a
	defb 000h
l12120_fin:
l12130:	defw l12130_fin,12130		;8616   12130
	defb 0afh,020h,028h,00fh,014h,02ch,059h,0f3h,016h,029h,0f2h,028h,01ch,034h,001h,02ch,059h,0f3h,016h,029h,02ch,043h	;861a   LINE (20,Y*5)-(308,Y*5),C
	defb 000h
l12130_fin:
l12140:	defw l12140_fin,12140		;8631   12140
	defb 083h	;8635   NEXT
	defb 000h
l12140_fin:
l12200:	defw l12200_fin,12200		;8637   12200
	defb 082h,020h,058h,0efh,011h,020h,0d9h,020h,00fh,024h,020h,0dch,020h,014h	;863b   FOR X=0 TO 36 STEP 3
	defb 000h
l12200_fin:
l12210:	defw l12210_fin,12210		;864a   12210
	defb 0afh,020h,028h,00fh,014h,0f1h,058h,0f3h,019h,02ch,011h,029h,0f2h,028h,00fh,014h,0f1h,058h,0f3h,019h,02ch,00fh,0b4h,029h	;864e   LINE (20+X*8,0)-(20+X*8,180),15
	defb 02ch,00fh,00fh	;8666
	defb 000h
l12210_fin:
l12220:	defw l12220_fin,12220		;866a   12220
	defb 083h	;866e   NEXT
	defb 000h
l12220_fin:

; Carga el mapa vacio (INI.DAT, todo llano) en la VRAM y explica las teclas
l12290:	defw l12290_fin,12290		;8670   12290
	defb 0c2h,020h,028h,00fh,014h,02ch,00fh,0c8h,029h,03ah	;8674   PSET (20,200):
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,020h,057h,020h,020h,020h,041h,020h,020h,020h,049h,020h,020h,020h,054h	;867e   PRINT #1,"     W   A   I   T   !"
	defb 020h,020h,020h,021h,022h	;8696
	defb 000h
l12290_fin:
;     Espera!
l12500:	defw l12500_fin,12500		;869c   12500
	defb 0cfh,020h,022h,069h,06eh,069h,02eh,064h,061h,074h,022h,02ch,053h	;86a0   BLOAD "ini.dat",S
	defb 000h
l12500_fin:
l12510:	defw l12510_fin,12510		;86ae   12510
	defb 0c2h,020h,028h,00fh,014h,02ch,00fh,0c0h,029h,03ah	;86b2   PSET (20,192):
	defb 091h,020h,023h,012h,02ch,022h,0b6h,0b0h,0bfh,0d9h,020h,0cah,020h,05bh,041h,05dh,02ch,05bh,057h,05dh,02ch,05bh,053h,05dh	;86bc   PRINT #1,"カーソル ハ [A],[W],[S],[Z] テ゛ 9 マス ,カーソル キーテ゛ 1 マス ウコ゛キマス"
	defb 02ch,05bh,05ah,05dh,020h,0c3h,0deh,020h,039h,020h,0cfh,0bdh,020h,02ch,0b6h,0b0h,0bfh,0d9h,020h,0b7h,0b0h,0c3h,0deh,020h	;86d4
	defb 031h,020h,0cfh,0bdh,020h,0b3h,0bah,0deh,0b7h,0cfh,0bdh,022h	;86ec
	defb 000h
l12510_fin:
;     El cursor se mueve 9 casillas con A, W, S y Z, y una con las teclas de cursor
l12600:	defw l12600_fin,12600		;86f9   12600
	defb 0c2h,020h,028h,00fh,014h,02ch,00fh,0c8h,029h,03ah	;86fd   PSET (20,200):
	defb 091h,020h,023h,012h,02ch,022h,05bh,031h,05dh,02dh,05bh,035h,05dh,020h,0a6h,020h,0b5h,0bdh,0c4h,020h,0c1h,0b9h,0b2h,020h	;8707   PRINT #1,"[1]-[5] ヲ オスト チケイ カ゛ キマリ ヲ ツケ Return キーテ゛ Map Make ハ END !"
	defb 0b6h,0deh,020h,0b7h,0cfh,0d8h,020h,0a6h,020h,0c2h,0b9h,020h,052h,065h,074h,075h,072h,06eh,020h,0b7h,0b0h,0c3h,0deh,020h	;871f
	defb 04dh,061h,070h,020h,04dh,061h,06bh,065h,020h,0cah,020h,045h,04eh,044h,020h,021h,022h	;8737
	defb 000h
l12600_fin:
;     Con 1 a 5 se pone el terreno; con RETURN se acaba el mapa

; El cursor, en la casilla 1,1
l12900:	defw l12900_fin,12900		;8749   12900
	defb 041h,058h,0efh,012h,03ah	;874d   AX=1:
	defb 041h,059h,0efh,012h,03ah	;8752   AY=1:
	defb 042h,058h,0efh,012h,03ah	;8757   BX=1:
	defb 042h,059h,0efh,012h,03ah	;875c   BY=1:
	defb 089h,020h,00eh,012h,034h	;8761   GOTO 13330
	defb 000h
l12900_fin:

; Las teclas: RETURN acaba, 1 a 5 ponen terreno, los cursores mueven una casilla y A, W, S, Z mueven nueve
l13000:	defw l13000_fin,13000		;8767   13000
	defb 08dh,020h,00eh,040h,09ch	;876b   GOSUB 40000
	defb 000h
l13000_fin:
l13010:	defw l13010_fin,13010		;8771   13010
	defb 08bh,020h,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8775   IF I$=CHR$(13) THEN
	defb 020h,00eh,098h,03ah	;8782    15000
	defb 000h
l13010_fin:
l13020:	defw l13020_fin,13020		;8787   13020
	defb 08bh,020h,049h,024h,0eeh,022h,030h,022h,020h,0f6h,020h,049h,024h,0f0h,022h,036h,022h,020h,0dah	;878b   IF I$>"0" AND I$<"6" THEN
	defb 020h,00eh,0b0h,036h	;879e    14000
	defb 000h
l13020_fin:
l13030:	defw l13030_fin,13030		;87a3   13030
	defb 08bh,020h,049h,024h,0eeh,0ffh,096h,028h,00fh,01bh,029h,020h,0f6h,020h,049h,024h,0f0h,0ffh,096h,028h,00fh,020h,029h,020h	;87a7   IF I$>CHR$(27) AND I$<CHR$(32) THEN
	defb 0dah	;87bf
	defb 020h,00eh,02ch,033h	;87c0    13100
	defb 000h
l13030_fin:
l13040:	defw l13040_fin,13040		;87c5   13040
	defb 08bh,020h,049h,024h,0efh,022h,053h,022h,020h,0f7h,020h,049h,024h,0efh,022h,073h,022h,020h,0dah	;87c9   IF I$="S" OR I$="s" THEN
	defb 020h,041h,058h,0efh,041h,058h,0f1h,01ah,03ah	;87dc    AX=AX+9:
	defb 089h,020h,00eh,090h,033h	;87e5   GOTO 13200
	defb 000h
l13040_fin:
l13050:	defw l13050_fin,13050		;87eb   13050
	defb 08bh,020h,049h,024h,0efh,022h,041h,022h,020h,0f7h,020h,049h,024h,0efh,022h,061h,022h,020h,0dah	;87ef   IF I$="A" OR I$="a" THEN
	defb 020h,041h,058h,0efh,041h,058h,0f2h,01ah,03ah	;8802    AX=AX-9:
	defb 089h,020h,00eh,090h,033h	;880b   GOTO 13200
	defb 000h
l13050_fin:
l13060:	defw l13060_fin,13060		;8811   13060
	defb 08bh,020h,049h,024h,0efh,022h,057h,022h,020h,0f7h,020h,049h,024h,0efh,022h,077h,022h,020h,0dah	;8815   IF I$="W" OR I$="w" THEN
	defb 020h,041h,059h,0efh,041h,059h,0f2h,01ah,03ah	;8828    AY=AY-9:
	defb 089h,020h,00eh,090h,033h	;8831   GOTO 13200
	defb 000h
l13060_fin:
l13070:	defw l13070_fin,13070		;8837   13070
	defb 08bh,020h,049h,024h,0efh,022h,05ah,022h,020h,0f7h,020h,049h,024h,0efh,022h,07ah,022h,020h,0dah	;883b   IF I$="Z" OR I$="z" THEN
	defb 020h,041h,059h,0efh,041h,059h,0f1h,01ah,03ah	;884e    AY=AY+9:
	defb 089h,020h,00eh,090h,033h	;8857   GOTO 13200
	defb 000h
l13070_fin:
l13090:	defw l13090_fin,13090		;885d   13090
	defb 089h,020h,00eh,0c8h,032h	;8861   GOTO 13000
	defb 000h
l13090_fin:

; Una casilla
l13100:	defw l13100_fin,13100		;8867   13100
	defb 08bh,020h,049h,024h,0efh,0ffh,096h,028h,00fh,01ch,029h,020h,0dah	;886b   IF I$=CHR$(28) THEN
	defb 020h,041h,058h,0efh,041h,058h,0f1h,012h	;8878    AX=AX+1
	defb 000h
l13100_fin:
l13110:	defw l13110_fin,13110		;8881   13110
	defb 08bh,020h,049h,024h,0efh,0ffh,096h,028h,00fh,01dh,029h,020h,0dah	;8885   IF I$=CHR$(29) THEN
	defb 020h,041h,058h,0efh,041h,058h,0f2h,012h	;8892    AX=AX-1
	defb 000h
l13110_fin:
l13120:	defw l13120_fin,13120		;889b   13120
	defb 08bh,020h,049h,024h,0efh,0ffh,096h,028h,00fh,01eh,029h,020h,0dah	;889f   IF I$=CHR$(30) THEN
	defb 020h,041h,059h,0efh,041h,059h,0f2h,012h	;88ac    AY=AY-1
	defb 000h
l13120_fin:
l13130:	defw l13130_fin,13130		;88b5   13130
	defb 08bh,020h,049h,024h,0efh,0ffh,096h,028h,00fh,01fh,029h,020h,0dah	;88b9   IF I$=CHR$(31) THEN
	defb 020h,041h,059h,0efh,041h,059h,0f1h,012h	;88c6    AY=AY+1
	defb 000h
l13130_fin:

; Sin salirse del mapa
l13200:	defw l13200_fin,13200		;88cf   13200
	defb 08bh,020h,041h,058h,0f0h,012h,020h,0dah	;88d3   IF AX<1 THEN
	defb 020h,041h,058h,0efh,012h	;88db    AX=1
	defb 000h
l13200_fin:
l13210:	defw l13210_fin,13210		;88e1   13210
	defb 08bh,020h,041h,059h,0f0h,012h,020h,0dah	;88e5   IF AY<1 THEN
	defb 020h,041h,059h,0efh,012h	;88ed    AY=1
	defb 000h
l13210_fin:
l13220:	defw l13220_fin,13220		;88f3   13220
	defb 08bh,020h,041h,058h,0eeh,00fh,024h,020h,0dah	;88f7   IF AX>36 THEN
	defb 020h,041h,058h,0efh,00fh,024h	;8900    AX=36
	defb 000h
l13220_fin:
l13230:	defw l13230_fin,13230		;8907   13230
	defb 08bh,020h,041h,059h,0eeh,00fh,024h,020h,0dah	;890b   IF AY>36 THEN
	defb 020h,041h,059h,0efh,00fh,024h	;8914    AY=36
	defb 000h
l13230_fin:

; Repinta la casilla que se deja, con lo que haya en la VRAM, y marca la nueva en blanco
l13300:	defw l13300_fin,13300		;891b   13300
	defb 043h,043h,0efh,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,042h,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,042h,058h,0f2h,012h	;891f   CC=VPEEK(&HF000+(BY-1)*36+BX-1)
	defb 029h	;8937
	defb 000h
l13300_fin:
l13310:	defw l13310_fin,13310		;8939   13310
	defb 0afh,020h,028h,028h,042h,058h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,015h,02ch,028h,042h,059h,0f2h,012h,029h,0f3h,016h,0f1h	;893d   LINE ((BX-1)*8+21,(BY-1)*5+1)-(BX*8+19,BY*5-1),C(CC),BF
	defb 012h,029h,0f2h,028h,042h,058h,0f3h,019h,0f1h,00fh,013h,02ch,042h,059h,0f3h,016h,0f2h,012h,029h,02ch,043h,028h,043h,043h	;8955
	defb 029h,02ch,042h,046h	;896d
	defb 000h
l13310_fin:
l13320:	defw l13320_fin,13320		;8972   13320
	defb 042h,058h,0efh,041h,058h,03ah	;8976   BX=AX:
	defb 042h,059h,0efh,041h,059h	;897c   BY=AY
	defb 000h
l13320_fin:
l13330:	defw l13330_fin,13330		;8982   13330
	defb 0afh,020h,028h,028h,042h,058h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,015h,02ch,028h,042h,059h,0f2h,012h,029h,0f3h,016h,0f1h	;8986   LINE ((BX-1)*8+21,(BY-1)*5+1)-(BX*8+19,BY*5-3),15,BF
	defb 012h,029h,0f2h,028h,042h,058h,0f3h,019h,0f1h,00fh,013h,02ch,042h,059h,0f3h,016h,0f2h,014h,029h,02ch,00fh,00fh,02ch,042h	;899e
	defb 046h	;89b6
	defb 000h
l13330_fin:
l13340:	defw l13340_fin,13340		;89b8   13340
	defb 089h,020h,00eh,0c8h,032h	;89bc   GOTO 13000
	defb 000h
l13340_fin:

; Pone el terreno: una raya en la casilla grande, el numero en la VRAM (0xF000) y tres por dos puntos en el plano pequenio
l14000:	defw l14000_fin,14000		;89c2   14000
	defb 0afh,020h,028h,028h,041h,058h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,015h,02ch,041h,059h,0f3h,016h,0f2h,013h,029h,0f2h,028h	;89c6   LINE ((AX-1)*8+21,AY*5-2)-(AX*8+19,AY*5-1),C(VAL(I$)),BF
	defb 041h,058h,0f3h,019h,0f1h,00fh,013h,02ch,041h,059h,0f3h,016h,0f2h,012h,029h,02ch,043h,028h,0ffh,094h,028h,049h,024h,029h	;89de
	defb 029h,02ch,042h,046h	;89f6
	defb 000h
l14000_fin:
l14010:	defw l14010_fin,14010		;89fb   14010
	defb 0c6h,020h,00ch,000h,0f0h,0f1h,028h,041h,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,041h,058h,0f2h,012h,02ch,0ffh,094h,028h	;89ff   VPOKE &HF000+(AY-1)*36+AX-1,VAL(I$)
	defb 049h,024h,029h	;8a17
	defb 000h
l14010_fin:
l14020:	defw l14020_fin,14020		;8a1b   14020
	defb 04ah,058h,0efh,028h,028h,041h,058h,0f2h,012h,029h,020h,0fch,020h,014h,029h,0f3h,00fh,00ah,0f1h,01ch,049h,001h,0f1h,028h	;8a1f   JX=((AX-1) \ 3)*10+329+((AX-1) MOD 3)*3
	defb 028h,041h,058h,0f2h,012h,029h,020h,0fbh,020h,014h,029h,0f3h,014h	;8a37
	defb 000h
l14020_fin:
l14030:	defw l14030_fin,14030		;8a45   14030
	defb 04ah,059h,0efh,028h,028h,041h,059h,0f2h,012h,029h,020h,0fch,020h,014h,029h,0f3h,018h,0f1h,012h,0f1h,028h,028h,041h,059h	;8a49   JY=((AY-1) \ 3)*7+1+((AY-1) MOD 3)*2
	defb 0f2h,012h,029h,020h,0fbh,020h,014h,029h,0f3h,013h	;8a61
	defb 000h
l14030_fin:
l14040:	defw l14040_fin,14040		;8a6c   14040
	defb 0afh,020h,028h,04ah,058h,02ch,04ah,059h,029h,0f2h,028h,04ah,058h,0f1h,013h,02ch,04ah,059h,0f1h,012h,029h,02ch,043h,028h	;8a70   LINE (JX,JY)-(JX+2,JY+1),C(VAL(I$)),BF
	defb 0ffh,094h,028h,049h,024h,029h,029h,02ch,042h,046h	;8a88
	defb 000h
l14040_fin:
l14200:	defw l14200_fin,14200		;8a93   14200
	defb 089h,020h,00eh,0c8h,032h	;8a97   GOTO 13000
	defb 000h
l14200_fin:

; Se guarda? Si no, al principio
l15000:	defw l15000_fin,15000		;8a9d   15000
	defb 0afh,020h,028h,011h,02ch,00fh,0c0h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h	;8aa1   LINE (0,192)-(511,211),1,BF
	defb 000h
l15000_fin:
l15010:	defw l15010_fin,15010		;8ab8   15010
	defb 0c2h,020h,028h,00fh,014h,02ch,00fh,0c0h,029h,03ah	;8abc   PSET (20,192):
	defb 091h,020h,023h,012h,02ch,022h,0bah,0c9h,020h,04dh,061h,070h,020h,0a6h,020h,053h,041h,056h,045h,020h,0bch,0cfh,0bdh,0b6h	;8ac6   PRINT #1,"コノ Map ヲ SAVE シマスカ ?  [Y] or [N]"
	defb 020h,03fh,020h,020h,05bh,059h,05dh,020h,06fh,072h,020h,05bh,04eh,05dh,022h	;8ade
	defb 000h
l15010_fin:
;     Guardas este mapa? [Y] si, [N] no
l15020:	defw l15020_fin,15020		;8aee   15020
	defb 08dh,020h,00eh,040h,09ch	;8af2   GOSUB 40000
	defb 000h
l15020_fin:
l15030:	defw l15030_fin,15030		;8af8   15030
	defb 08bh,020h,049h,024h,0efh,022h,079h,022h,020h,0f7h,020h,049h,024h,0efh,022h,059h,022h,020h,0dah	;8afc   IF I$="y" OR I$="Y" THEN
	defb 020h,00eh,0fch,03ah	;8b0f    15100
	defb 000h
l15030_fin:
l15040:	defw l15040_fin,15040		;8b14   15040
	defb 08bh,020h,049h,024h,0efh,022h,06eh,022h,020h,0f7h,020h,049h,024h,0efh,022h,04eh,022h,020h,0dah	;8b18   IF I$="n" OR I$="N" THEN
	defb 020h,08ah	;8b2b    RUN
	defb 000h
l15040_fin:
l15050:	defw l15050_fin,15050		;8b2e   15050
	defb 089h,020h,00eh,0ach,03ah	;8b32   GOTO 15020
	defb 000h
l15050_fin:

; Pide la casilla del cuartel enemigo, X e Y, con dos cifras: solo cuentan las dos ultimas que se pulsan
l15100:	defw l15100_fin,15100		;8b38   15100
	defb 0c2h,020h,028h,00fh,014h,02ch,00fh,0c0h,029h,03ah	;8b3c   PSET (20,192):
	defb 091h,020h,023h,012h,02ch,022h,0c3h,0b7h,020h,0c9h,020h,0bch,0dah,0b2h,0cch,0deh,020h,0cah,020h,0c4h,0deh,0bah,0c6h,020h	;8b46   PRINT #1,"テキ ノ シレイフ゛ ハ ト゛コニ シマスカ ?        "
	defb 0bch,0cfh,0bdh,0b6h,020h,03fh,020h,020h,020h,020h,020h,020h,020h,020h,022h	;8b5e
	defb 000h
l15100_fin:
;     Donde pones el cuartel enemigo?
l15110:	defw l15110_fin,15110		;8b6e   15110
	defb 0c2h,020h,028h,00fh,03ch,02ch,00fh,0c8h,029h,03ah	;8b72   PSET (60,200):
	defb 091h,020h,023h,012h,02ch,022h,058h,03dh,022h,03ah	;8b7c   PRINT #1,"X=":
	defb 051h,024h,0efh,022h,030h,030h,022h	;8b86   Q$="00"
	defb 000h
l15110_fin:
l15200:	defw l15200_fin,15200		;8b8e   15200
	defb 0c2h,020h,028h,00fh,04ch,02ch,00fh,0c8h,029h,03ah	;8b92   PSET (76,200):
	defb 091h,020h,023h,012h,02ch,051h,024h	;8b9c   PRINT #1,Q$
	defb 000h
l15200_fin:
l15210:	defw l15210_fin,15210		;8ba4   15210
	defb 08dh,020h,00eh,040h,09ch	;8ba8   GOSUB 40000
	defb 000h
l15210_fin:
l15220:	defw l15220_fin,15220		;8bae   15220
	defb 08bh,020h,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8bb2   IF I$=CHR$(13) THEN
	defb 020h,00eh,0c4h,03bh	;8bbf    15300
	defb 000h
l15220_fin:
l15230:	defw l15230_fin,15230		;8bc4   15230
	defb 08bh,020h,049h,024h,0f0h,022h,030h,022h,020h,0f7h,020h,049h,024h,0eeh,022h,039h,022h,020h,0dah	;8bc8   IF I$<"0" OR I$>"9" THEN
	defb 020h,00eh,06ah,03bh	;8bdb    15210
	defb 000h
l15230_fin:
l15240:	defw l15240_fin,15240		;8be0   15240
	defb 051h,024h,0efh,0ffh,082h,028h,051h,024h,0f1h,049h,024h,02ch,013h,029h,03ah	;8be4   Q$=RIGHT$(Q$+I$,2):
	defb 089h,020h,00eh,060h,03bh	;8bf3   GOTO 15200
	defb 000h
l15240_fin:
l15300:	defw l15300_fin,15300		;8bf9   15300
	defb 058h,0efh,0ffh,094h,028h,051h,024h,029h	;8bfd   X=VAL(Q$)
	defb 000h
l15300_fin:
l15310:	defw l15310_fin,15310		;8c06   15310
	defb 0c2h,020h,028h,00fh,06ch,02ch,00fh,0c8h,029h,03ah	;8c0a   PSET (108,200):
	defb 091h,020h,023h,012h,02ch,022h,059h,03dh,022h,03ah	;8c14   PRINT #1,"Y=":
	defb 051h,024h,0efh,022h,030h,030h,022h	;8c1e   Q$="00"
	defb 000h
l15310_fin:
l15400:	defw l15400_fin,15400		;8c26   15400
	defb 0c2h,020h,028h,00fh,07ch,02ch,00fh,0c8h,029h,03ah	;8c2a   PSET (124,200):
	defb 091h,020h,023h,012h,02ch,051h,024h	;8c34   PRINT #1,Q$
	defb 000h
l15400_fin:
l15410:	defw l15410_fin,15410		;8c3c   15410
	defb 08dh,020h,00eh,040h,09ch	;8c40   GOSUB 40000
	defb 000h
l15410_fin:
l15420:	defw l15420_fin,15420		;8c46   15420
	defb 08bh,020h,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8c4a   IF I$=CHR$(13) THEN
	defb 020h,00eh,08ch,03ch	;8c57    15500
	defb 000h
l15420_fin:
l15430:	defw l15430_fin,15430		;8c5c   15430
	defb 08bh,020h,049h,024h,0f0h,022h,030h,022h,020h,0f7h,020h,049h,024h,0eeh,022h,039h,022h,020h,0dah	;8c60   IF I$<"0" OR I$>"9" THEN
	defb 020h,00eh,032h,03ch	;8c73    15410
	defb 000h
l15430_fin:
l15440:	defw l15440_fin,15440		;8c78   15440
	defb 051h,024h,0efh,0ffh,082h,028h,051h,024h,0f1h,049h,024h,02ch,013h,029h,03ah	;8c7c   Q$=RIGHT$(Q$+I$,2):
	defb 089h,020h,00eh,028h,03ch	;8c8b   GOTO 15400
	defb 000h
l15440_fin:
l15500:	defw l15500_fin,15500		;8c91   15500
	defb 059h,0efh,0ffh,094h,028h,051h,024h,029h	;8c95   Y=VAL(Q$)
	defb 000h
l15500_fin:

; Comprueba que este en el mapa. Pero pone AND donde hace falta OR: X = 0 se acepta si Y vale 1 o mas, y al reves
l15505:	defw l15505_fin,15505		;8c9e   15505
	defb 08bh,020h,058h,0f0h,012h,020h,0f6h,020h,059h,0f0h,012h,020h,0f7h,020h,058h,0eeh,00fh,024h,020h,0f7h,020h,059h,0eeh,00fh	;8ca2   IF X<1 AND Y<1 OR X>36 OR Y>36 THEN
	defb 024h,020h,0dah	;8cba
	defb 020h,0c0h,03ah	;8cbd    BEEP:
	defb 0afh,020h,028h,011h,02ch,00fh,0c0h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h,03ah	;8cc0   LINE (0,192)-(511,211),1,BF:
	defb 089h,020h,00eh,098h,03ah	;8cd7   GOTO 15000
	defb 000h
l15505_fin:

; No puede estar en el rio
l15510:	defw l15510_fin,15510		;8cdd   15510
	defb 08bh,020h,0ffh,098h,028h,00ch,000h,0f0h,0f1h,028h,059h,0f2h,012h,029h,0f3h,00fh,024h,0f1h,058h,0f2h,012h,029h,0efh,014h	;8ce1   IF VPEEK(&HF000+(Y-1)*36+X-1)=3 THEN
	defb 020h,0dah	;8cf9
	defb 020h,0c0h,03ah	;8cfb    BEEP:
	defb 0afh,020h,028h,011h,02ch,00fh,0c0h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h,03ah	;8cfe   LINE (0,192)-(511,211),1,BF:
	defb 089h,020h,00eh,0fch,03ah	;8d15   GOTO 15100
	defb 000h
l15510_fin:

; Se apunta para el hueco que toca
l15520:	defw l15520_fin,15520		;8d1b   15520
	defb 058h,028h,052h,04fh,0f1h,012h,029h,0efh,058h,03ah	;8d1f   X(RO+1)=X:
	defb 059h,028h,052h,04fh,0f1h,012h,029h,0efh,059h	;8d29   Y(RO+1)=Y
	defb 000h
l15520_fin:
l15550:	defw l15550_fin,15550		;8d33   15550
	defb 0afh,020h,028h,011h,02ch,00fh,0c0h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h	;8d37   LINE (0,192)-(511,211),1,BF
	defb 000h
l15550_fin:

; Guarda el mapa dos veces: MAPn.DAT, los numeros (de la VRAM), y MAPn.MAP, el dibujo del plano pequenio
l16000:	defw l16000_fin,16000		;8d4e   16000
	defb 053h,024h,0efh,0ffh,093h,028h,052h,04fh,0f1h,012h,029h	;8d52   S$=STR$(RO+1)
	defb 000h
l16000_fin:
l16010:	defw l16010_fin,16010		;8d5e   16010
	defb 053h,024h,0efh,0ffh,082h,028h,053h,024h,02ch,0ffh,092h,028h,053h,024h,029h,0f2h,012h,029h	;8d62   S$=RIGHT$(S$,LEN(S$)-1)
	defb 000h
l16010_fin:
l16030:	defw l16030_fin,16030		;8d75   16030
	defb 043h,024h,0efh,022h,04dh,041h,050h,022h,0f1h,053h,024h,0f1h,022h,02eh,044h,041h,054h,022h	;8d79   C$="MAP"+S$+".DAT"
	defb 000h
l16030_fin:
l16040:	defw l16040_fin,16040		;8d8c   16040
	defb 0d0h,020h,043h,024h,02ch,00ch,000h,0f0h,02ch,00ch,010h,0f5h,02ch,053h	;8d90   BSAVE C$,&HF000,&HF510,S
	defb 000h
l16040_fin:
l16130:	defw l16130_fin,16130		;8d9f   16130
	defb 043h,024h,0efh,022h,04dh,041h,050h,022h,0f1h,053h,024h,0f1h,022h,02eh,04dh,041h,050h,022h	;8da3   C$="MAP"+S$+".MAP"
	defb 000h
l16130_fin:
l16140:	defw l16140_fin,16140		;8db6   16140
	defb 0d6h,020h,028h,01ch,048h,001h,02ch,011h,029h,0f2h,028h,01ch,0c1h,001h,02ch,00fh,054h,029h,020h,0d9h,020h,043h,024h	;8dba   COPY (328,0)-(449,84) TO C$
	defb 000h
l16140_fin:

; El nombre: hasta 20 letras, rellenado con espacios
l17000:	defw l17000_fin,17000		;8dd2   17000
	defb 0c5h,020h,011h	;8dd6   SCREEN 0
	defb 000h
l17000_fin:
l17110:	defw l17110_fin,17110		;8dda   17110
	defb 0d8h,020h,00fh,00ah,02ch,016h	;8dde   LOCATE 10,5
	defb 000h
l17110_fin:
l17200:	defw l17200_fin,17200		;8de5   17200
	defb 085h,020h,022h,04dh,041h,050h,020h,0c9h,020h,0c5h,0cfh,0b4h,020h,0cah,020h,028h,032h,030h,020h,0d3h,0bch,0deh,020h,0b2h	;8de9   INPUT "MAP ノ ナマエ ハ (20 モシ゛ イナイ !)   ";D$
	defb 0c5h,0b2h,020h,021h,029h,020h,020h,020h,022h,03bh,044h,024h	;8e01
	defb 000h
l17200_fin:
;     El nombre del mapa (20 letras como mucho!)
l17210:	defw l17210_fin,17210		;8e0e   17210
	defb 08bh,020h,044h,024h,0efh,022h,022h,020h,0dah	;8e12   IF D$="" THEN
	defb 020h,00eh,030h,043h	;8e1b    17200
	defb 000h
l17210_fin:
l17220:	defw l17220_fin,17220		;8e20   17220
	defb 08bh,020h,0ffh,092h,028h,044h,024h,029h,0eeh,00fh,014h,020h,0dah	;8e24   IF LEN(D$)>20 THEN
	defb 020h,00eh,030h,043h	;8e31    17200
	defb 000h
l17220_fin:
l17230:	defw l17230_fin,17230		;8e36   17230
	defb 044h,024h,0efh,0ffh,081h,028h,044h,024h,0f1h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8e3a   D$=LEFT$(D$+"                     ",20)
	defb 020h,020h,020h,020h,020h,020h,020h,022h,02ch,00fh,014h,029h	;8e52
	defb 000h
l17230_fin:
l17240:	defw l17240_fin,17240		;8e5f   17240
	defb 041h,024h,028h,052h,04fh,0f1h,012h,029h,0efh,044h,024h	;8e63   A$(RO+1)=D$
	defb 000h
l17240_fin:
l17260:	defw l17260_fin,17260		;8e6f   17260
	defb 052h,04fh,0efh,052h,04fh,0f1h,012h	;8e73   RO=RO+1
	defb 000h
l17260_fin:

; Vuelve a escribir MAPTITLE entero, con un mapa mas
l17500:	defw l17500_fin,17500		;8e7b   17500
	defb 0b0h,020h,022h,04dh,041h,050h,054h,049h,054h,04ch,045h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,013h	;8e7f   OPEN "MAPTITLE" FOR OUTPUT AS #2
	defb 000h
l17500_fin:
l17510:	defw l17510_fin,17510		;8e97   17510
	defb 091h,020h,023h,013h,02ch,052h,04fh	;8e9b   PRINT #2,RO
	defb 000h
l17510_fin:
l17520:	defw l17520_fin,17520		;8ea3   17520
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah	;8ea7   FOR I=1 TO 10
	defb 000h
l17520_fin:
l17530:	defw l17530_fin,17530		;8eb2   17530
	defb 091h,020h,023h,013h,02ch,041h,024h,028h,049h,029h	;8eb6   PRINT #2,A$(I)
	defb 000h
l17530_fin:
l17540:	defw l17540_fin,17540		;8ec1   17540
	defb 091h,020h,023h,013h,02ch,058h,028h,049h,029h	;8ec5   PRINT #2,X(I)
	defb 000h
l17540_fin:
l17550:	defw l17550_fin,17550		;8ecf   17550
	defb 091h,020h,023h,013h,02ch,059h,028h,049h,029h	;8ed3   PRINT #2,Y(I)
	defb 000h
l17550_fin:
l17560:	defw l17560_fin,17560		;8edd   17560
	defb 083h	;8ee1   NEXT
	defb 000h
l17560_fin:
l17570:	defw l17570_fin,17570		;8ee3   17570
	defb 0b4h,020h,023h,013h	;8ee7   CLOSE #2
	defb 000h
l17570_fin:

; Jugarlo ya?
l18000:	defw l18000_fin,18000		;8eec   18000
	defb 09fh	;8ef0   CLS
	defb 000h
l18000_fin:
l18010:	defw l18010_fin,18010		;8ef2   18010
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ah	;8ef6   LOCATE 10,10
	defb 000h
l18010_fin:
l18020:	defw l18020_fin,18020		;8efe   18020
	defb 091h,020h,022h,0b2h,0cfh,020h,0c2h,0b8h,0afh,0c0h,020h,04dh,061h,070h,020h,0c3h,0deh,020h,050h,04ch,041h,059h,020h,0bch	;8f02   PRINT "イマ ツクッタ Map テ゛ PLAY シマスカ ? [Y] or [N]"
	defb 0cfh,0bdh,0b6h,020h,03fh,020h,05bh,059h,05dh,020h,06fh,072h,020h,05bh,04eh,05dh,022h	;8f1a
	defb 000h
l18020_fin:
;     Juegas con el mapa que acabas de hacer? [Y] si, [N] no
l18100:	defw l18100_fin,18100		;8f2c   18100
	defb 08dh,020h,00eh,040h,09ch	;8f30   GOSUB 40000
	defb 000h
l18100_fin:
l18110:	defw l18110_fin,18110		;8f36   18110
	defb 08bh,020h,049h,024h,0efh,022h,079h,022h,020h,0f7h,020h,049h,024h,0efh,022h,059h,022h,020h,0dah	;8f3a   IF I$="y" OR I$="Y" THEN
	defb 020h,04dh,0efh,052h,04fh,03ah	;8f4d    M=RO:
	defb 089h,020h,00eh,000h,07dh	;8f53   GOTO 32000
	defb 000h
l18110_fin:
l18120:	defw l18120_fin,18120		;8f59   18120
	defb 08bh,020h,049h,024h,0efh,022h,04eh,022h,020h,0f7h,020h,049h,024h,0efh,022h,06eh,022h,020h,0dah	;8f5d   IF I$="N" OR I$="n" THEN
	defb 020h,08ah	;8f70    RUN
	defb 000h
l18120_fin:
l18130:	defw l18130_fin,18130		;8f73   18130
	defb 089h,020h,00eh,0b4h,046h	;8f77   GOTO 18100
	defb 000h
l18130_fin:

; Elegir mapa: los nombres, de dos en dos, numerados desde 0
l30000:	defw l30000_fin,30000		;8f7d   30000
	defb 08dh,020h,00eh,0c8h,0afh	;8f81   GOSUB 45000
	defb 000h
l30000_fin:
l30010:	defw l30010_fin,30010		;8f87   30010
	defb 0c5h,020h,018h,03ah	;8f8b   SCREEN 7:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,050h,0c3h	;8f8f   ON ERROR GOTO 50000
	defb 000h
l30010_fin:
l30090:	defw l30090_fin,30090		;8f99   30090
	defb 08bh,020h,052h,04fh,0f0h,012h,020h,0dah	;8f9d   IF RO<1 THEN
	defb 020h,00eh,0b8h,088h	;8fa5    35000
	defb 000h
l30090_fin:
l30100:	defw l30100_fin,30100		;8faa   30100
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,052h,04fh	;8fae   FOR I=1 TO RO
	defb 000h
l30100_fin:
l30110:	defw l30110_fin,30110		;8fb9   30110
	defb 0c2h,020h,028h,00fh,028h,0f1h,028h,028h,049h,0f2h,012h,029h,020h,0fbh,020h,013h,029h,0f3h,00fh,0f0h,02ch,028h,028h,049h	;8fbd   PSET (40+((I-1) MOD 2)*240,((I-1) \ 2)*8)
	defb 0f2h,012h,029h,020h,0fch,020h,013h,029h,0f3h,019h,029h	;8fd5
	defb 000h
l30110_fin:
l30120:	defw l30120_fin,30120		;8fe1   30120
	defb 091h,020h,023h,012h,02ch,022h,05bh,022h,03bh,0ffh,096h,028h,00fh,02fh,0f1h,049h,029h,03bh,022h,05dh,020h,022h,03bh,041h	;8fe5   PRINT #1,"[";CHR$(47+I);"] ";A$(I)
	defb 024h,028h,049h,029h	;8ffd
	defb 000h
l30120_fin:
l30130:	defw l30130_fin,30130		;9002   30130
	defb 083h	;9006   NEXT
	defb 000h
l30130_fin:

; Espera un numero
l30200:	defw l30200_fin,30200		;9008   30200
	defb 0c2h,020h,028h,00fh,078h,02ch,00fh,03ch,029h,03ah	;900c   PSET (120,60):
	defb 091h,020h,023h,012h,02ch,022h,050h,055h,053h,048h,020h,020h,05bh,030h,05dh,020h,02dh,020h,05bh,022h,03bh,0ffh,096h,028h	;9016   PRINT #1,"PUSH  [0] - [";CHR$(47+RO);"]"
	defb 00fh,02fh,0f1h,052h,04fh,029h,03bh,022h,05dh,022h	;902e
	defb 000h
l30200_fin:
;     Pulsa de [0] a [...]
l30210:	defw l30210_fin,30210		;9039   30210
	defb 08dh,020h,00eh,040h,09ch	;903d   GOSUB 40000
	defb 000h
l30210_fin:
l30220:	defw l30220_fin,30220		;9043   30220
	defb 08bh,020h,049h,024h,0f0h,022h,030h,022h,020h,0f7h,020h,049h,024h,0eeh,0ffh,096h,028h,00fh,02fh,0f1h,052h,04fh,029h,020h	;9047   IF I$<"0" OR I$>CHR$(47+RO) THEN
	defb 0dah	;905f
	defb 020h,00eh,002h,076h	;9060    30210
	defb 000h
l30220_fin:
l30230:	defw l30230_fin,30230		;9065   30230
	defb 04dh,0efh,0ffh,094h,028h,049h,024h,029h,0f1h,012h,03ah	;9069   M=VAL(I$)+1:
	defb 043h,024h,0efh,0ffh,082h,028h,0ffh,093h,028h,04dh,029h,02ch,0ffh,092h,028h,0ffh,093h,028h,04dh,029h,029h,0f2h,012h,029h	;9074   C$=RIGHT$(STR$(M),LEN(STR$(M))-1)
	defb 000h
l30230_fin:
l30240:	defw l30240_fin,30240		;908d   30240
	defb 0c2h,020h,028h,00fh,078h,02ch,00fh,03ch,029h,03ah	;9091   PSET (120,60):
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;909b   PRINT #1,"                      "
	defb 020h,020h,020h,020h,022h	;90b3
	defb 000h
l30240_fin:
l30250:	defw l30250_fin,30250		;90b9   30250
	defb 0c2h,020h,028h,00fh,078h,02ch,00fh,03ch,029h,03ah	;90bd   PSET (120,60):
	defb 091h,020h,023h,012h,02ch,041h,024h,028h,04dh,029h	;90c7   PRINT #1,A$(M)
	defb 000h
l30250_fin:

; Ensenia el plano (MAPn.MAP), carga los numeros en la VRAM y pregunta
l30300:	defw l30300_fin,30300		;90d2   30300
	defb 042h,024h,0efh,022h,04dh,041h,050h,022h,0f1h,043h,024h,0f1h,022h,02eh,04dh,041h,050h,022h	;90d6   B$="MAP"+C$+".MAP"
	defb 000h
l30300_fin:
l30310:	defw l30310_fin,30310		;90e9   30310
	defb 0d6h,020h,042h,024h,020h,0d9h,020h,028h,00fh,0c8h,02ch,00fh,064h,029h	;90ed   COPY B$ TO (200,100)
	defb 000h
l30310_fin:
l30320:	defw l30320_fin,30320		;90fc   30320
	defb 0afh,020h,028h,00fh,0c8h,02ch,00fh,0b8h,029h,0f2h,028h,01ch,040h,001h,02ch,00fh,0b8h,029h,02ch,015h	;9100   LINE (200,184)-(320,184),4
	defb 000h
l30320_fin:
l30330:	defw l30330_fin,30330		;9115   30330
	defb 042h,024h,0efh,022h,04dh,041h,050h,022h,0f1h,043h,024h,0f1h,022h,02eh,044h,041h,054h,022h	;9119   B$="MAP"+C$+".DAT"
	defb 000h
l30330_fin:
l30340:	defw l30340_fin,30340		;912c   30340
	defb 0cfh,020h,042h,024h,02ch,053h	;9130   BLOAD B$,S
	defb 000h
l30340_fin:
l30350:	defw l30350_fin,30350		;9137   30350
	defb 0c2h,020h,028h,00fh,078h,02ch,00fh,03ch,029h,03ah	;913b   PSET (120,60):
	defb 091h,020h,023h,012h,02ch,022h,0bah,0dah,0c3h,0deh,020h,050h,06ch,061h,079h,020h,03fh,020h,05bh,059h,05dh,020h,06fh,072h	;9145   PRINT #1,"コレテ゛ Play ? [Y] or [N] or [M]=MENU"
	defb 020h,05bh,04eh,05dh,020h,06fh,072h,020h,05bh,04dh,05dh,03dh,04dh,045h,04eh,055h,022h	;915d
	defb 000h
l30350_fin:
;     Juegas con este? [Y] si, [N] no, [M] menu

; Si, no, o M para volver al menu. Vale tambien con el teclado en kana, donde N, Y y M escriben ミ, ン y も
l30400:	defw l30400_fin,30400		;916f   30400
	defb 08dh,020h,00eh,040h,09ch	;9173   GOSUB 40000
	defb 000h
l30400_fin:
l30410:	defw l30410_fin,30410		;9179   30410
	defb 08bh,020h,049h,024h,0efh,022h,06eh,022h,020h,0f7h,020h,049h,024h,0efh,022h,04eh,022h,020h,0f7h,020h,049h,024h,0efh,022h	;917d   IF I$="n" OR I$="N" OR I$="ミ" THEN
	defb 0d0h,022h,020h,0dah	;9195
	defb 020h,00eh,088h,077h	;9199    30600
	defb 000h
l30410_fin:
l30420:	defw l30420_fin,30420		;919e   30420
	defb 08bh,020h,049h,024h,0efh,022h,059h,022h,020h,0f7h,020h,049h,024h,0efh,022h,079h,022h,020h,0f7h,020h,049h,024h,0efh,022h	;91a2   IF I$="Y" OR I$="y" OR I$="ン" THEN
	defb 0ddh,022h,020h,0dah	;91ba
	defb 020h,00eh,000h,07dh	;91be    32000
	defb 000h
l30420_fin:
l30425:	defw l30425_fin,30425		;91c3   30425
	defb 08bh,020h,049h,024h,0efh,022h,06dh,022h,020h,0f7h,020h,049h,024h,0efh,022h,04dh,022h,020h,0f7h,020h,049h,024h,0efh,022h	;91c7   IF I$="m" OR I$="M" OR I$="も" THEN
	defb 0f3h,022h,020h,0dah	;91df
	defb 020h,08ah	;91e3    RUN
	defb 000h
l30425_fin:
l30430:	defw l30430_fin,30430		;91e6   30430
	defb 089h,020h,00eh,0c0h,076h	;91ea   GOTO 30400
	defb 000h
l30430_fin:

; No: borra el plano y vuelve a preguntar
l30600:	defw l30600_fin,30600		;91f0   30600
	defb 0c2h,020h,028h,00fh,078h,02ch,00fh,03ch,029h,03ah	;91f4   PSET (120,60):
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;91fe   PRINT #1,"                                   "
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,022h	;9216
	defb 000h
l30600_fin:
l30610:	defw l30610_fin,30610		;9229   30610
	defb 0afh,020h,028h,00fh,0c8h,02ch,00fh,064h,029h,0f2h,028h,01ch,040h,001h,02ch,00fh,0b8h,029h,02ch,012h,02ch,042h,046h	;922d   LINE (200,100)-(320,184),1,BF
	defb 000h
l30610_fin:
l30620:	defw l30620_fin,30620		;9245   30620
	defb 089h,020h,00eh,0f8h,075h	;9249   GOTO 30200
	defb 000h
l30620_fin:

; Si: deja en 0xDD2E, 0xDD2F y 0xDD30 la casilla del cuartel y el numero del mapa, y prueba que el disco se pueda escribir
l32000:	defw l32000_fin,32000		;924f   32000
	defb 03ah,08fh,0e6h,052h,055h,04eh	;9253   'RUN
	defb 000h
l32000_fin:
l32010:	defw l32010_fin,32010		;925a   32010
	defb 098h,020h,00ch,02eh,0ddh,02ch,058h,028h,04dh,029h	;925e   POKE &HDD2E,X(M)
	defb 000h
l32010_fin:
l32020:	defw l32020_fin,32020		;9269   32020
	defb 098h,020h,00ch,02fh,0ddh,02ch,059h,028h,04dh,029h	;926d   POKE &HDD2F,Y(M)
	defb 000h
l32020_fin:
l32030:	defw l32030_fin,32030		;9278   32030
	defb 098h,020h,00ch,030h,0ddh,02ch,04dh	;927c   POKE &HDD30,M
	defb 000h
l32030_fin:
l32100:	defw l32100_fin,32100		;9284   32100
	defb 0c5h,020h,011h,03ah	;9288   SCREEN 0:
	defb 09fh	;928c   CLS
	defb 000h
l32100_fin:
l32200:	defw l32200_fin,32200		;928e   32200
	defb 0d8h,020h,00fh,00ah,02ch,016h,03ah	;9292   LOCATE 10,5:
	defb 091h,020h,022h,057h,020h,061h,020h,069h,020h,074h,020h,020h,020h,020h,04dh,020h,06fh,020h,06dh,020h,065h,020h,06eh,020h	;9299   PRINT "W a i t    M o m e n t "
	defb 074h,020h,022h	;92b1
	defb 000h
l32200_fin:
;     Espera un momento
l32250:	defw l32250_fin,32250		;92b5   32250
	defb 08dh,020h,00eh,078h,0e6h	;92b9   GOSUB 59000
	defb 000h
l32250_fin:

; Pasa a INI. Si el disco no lo tiene, a la 51000
l32900:	defw l32900_fin,32900		;92bf   32900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,038h,0c7h	;92c3   ON ERROR GOTO 51000
	defb 000h
l32900_fin:
l32990:	defw l32990_fin,32990		;92cd   32990
	defb 08ah,020h,022h,049h,04eh,049h,022h	;92d1   RUN "INI"
	defb 000h
l32990_fin:

; Un disco sin mapas: pide el bueno y empieza de nuevo
l35000:	defw l35000_fin,35000		;92d9   35000
	defb 0c5h,020h,011h	;92dd   SCREEN 0
	defb 000h
l35000_fin:
l35010:	defw l35010_fin,35010		;92e1   35010
	defb 0d8h,020h,00fh,00ah,02ch,017h,03ah	;92e5   LOCATE 10,6:
	defb 091h,020h,022h,0bah,0c9h,020h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,020h,0c6h,0cah,020h,04dh,061h,070h,020h,044h,061h,074h	;92ec   PRINT "コノ テ゛ィスケット ニハ Map Data カ゛ アリマセン"
	defb 061h,020h,0b6h,0deh,020h,0b1h,0d8h,0cfh,0beh,0ddh,022h	;9304
	defb 000h
l35010_fin:
;     En este disquete no hay mapas
l35020:	defw l35020_fin,35020		;9310   35020
	defb 0d8h,020h,00fh,00ah,02ch,019h,03ah	;9314   LOCATE 10,8:
	defb 091h,020h,022h,0c0h,0c0h,0deh,0bch,0b2h,020h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,020h,0a6h,020h,044h,072h,069h,076h,065h	;931b   PRINT "タタ゛シイ テ゛ィスケット ヲ Drive [A] ニ イレタ アト"
	defb 020h,05bh,041h,05dh,020h,0c6h,020h,0b2h,0dah,0c0h,020h,0b1h,0c4h,022h	;9333
	defb 000h
l35020_fin:
;     Mete el disquete correcto en la unidad A y despues
l35030:	defw l35030_fin,35030		;9342   35030
	defb 0d8h,020h,00fh,014h,02ch,00fh,00ah,03ah	;9346   LOCATE 20,10:
	defb 091h,020h,022h,048h,069h,074h,020h,020h,052h,065h,074h,075h,072h,06eh,020h,020h,04bh,065h,079h,022h	;934e   PRINT "Hit  Return  Key"
	defb 000h
l35030_fin:
;     pulsa RETURN
l35100:	defw l35100_fin,35100		;9363   35100
	defb 08dh,020h,00eh,040h,09ch	;9367   GOSUB 40000
	defb 000h
l35100_fin:
l35110:	defw l35110_fin,35110		;936d   35110
	defb 08bh,020h,049h,024h,0f0h,0eeh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9371   IF I$<>CHR$(13) THEN
	defb 020h,00eh,01ch,089h	;937f    35100
	defb 000h
l35110_fin:
l35190:	defw l35190_fin,35190		;9384   35190
	defb 08ah	;9388   RUN
	defb 000h
l35190_fin:

; Un disco sin el programa: pide el bueno y lo vuelve a intentar
l35500:	defw l35500_fin,35500		;938a   35500
	defb 0c5h,020h,011h	;938e   SCREEN 0
	defb 000h
l35500_fin:
l35510:	defw l35510_fin,35510		;9392   35510
	defb 0d8h,020h,00fh,00ah,02ch,017h,03ah	;9396   LOCATE 10,6:
	defb 091h,020h,022h,0bah,0c9h,020h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,020h,0c6h,0cah,020h,04dh,061h,069h,06eh,020h,050h,072h	;939d   PRINT "コノ テ゛ィスケット ニハ Main Program カ゛ アリマセン"
	defb 06fh,067h,072h,061h,06dh,020h,0b6h,0deh,020h,0b1h,0d8h,0cfh,0beh,0ddh,022h	;93b5
	defb 000h
l35510_fin:
;     En este disquete no esta el programa principal
l35520:	defw l35520_fin,35520		;93c5   35520
	defb 0d8h,020h,00fh,00ah,02ch,019h,03ah	;93c9   LOCATE 10,8:
	defb 091h,020h,022h,0c0h,0c0h,0deh,0bch,0b2h,020h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,020h,0a6h,020h,044h,072h,069h,076h,065h	;93d0   PRINT "タタ゛シイ テ゛ィスケット ヲ Drive [A] ニ イレタ アト"
	defb 020h,05bh,041h,05dh,020h,0c6h,020h,0b2h,0dah,0c0h,020h,0b1h,0c4h,022h	;93e8
	defb 000h
l35520_fin:
;     Mete el disquete correcto en la unidad A y despues
l35530:	defw l35530_fin,35530		;93f7   35530
	defb 0d8h,020h,00fh,014h,02ch,00fh,00ah,03ah	;93fb   LOCATE 20,10:
	defb 091h,020h,022h,048h,069h,074h,020h,020h,052h,065h,074h,075h,072h,06eh,020h,020h,04bh,065h,079h,022h	;9403   PRINT "Hit  Return  Key"
	defb 000h
l35530_fin:
;     pulsa RETURN
l35600:	defw l35600_fin,35600		;9418   35600
	defb 08dh,020h,00eh,040h,09ch	;941c   GOSUB 40000
	defb 000h
l35600_fin:
l35610:	defw l35610_fin,35610		;9422   35610
	defb 08bh,020h,049h,024h,0f0h,0eeh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9426   IF I$<>CHR$(13) THEN
	defb 020h,00eh,010h,08bh	;9434    35600
	defb 000h
l35610_fin:
l35620:	defw l35620_fin,35620		;9439   35620
	defb 089h,020h,00eh,084h,080h	;943d   GOTO 32900
	defb 000h
l35620_fin:

; Espera una tecla. Mientras, gasta numeros al azar: asi cada partida sale distinta segun lo que se tarde
l40000:	defw l40000_fin,40000		;9443   40000
	defb 049h,024h,0efh,0ech,03ah	;9447   I$=INKEY$:
	defb 08bh,020h,049h,024h,0f0h,0eeh,022h,022h,020h,0dah	;944c   IF I$<>"" THEN
	defb 020h,00eh,040h,09ch	;9456    40000
	defb 000h
l40000_fin:
l40010:	defw l40010_fin,40010		;945b   40010
	defb 049h,024h,0efh,0ech,03ah	;945f   I$=INKEY$:
	defb 044h,055h,0efh,0ffh,088h,028h,012h,029h,03ah	;9464   DU=RND(1):
	defb 08bh,020h,049h,024h,0efh,022h,022h,020h,0dah	;946d   IF I$="" THEN
	defb 020h,00eh,04ah,09ch	;9476    40010
	defb 000h
l40010_fin:
l40020:	defw l40020_fin,40020		;947b   40020
	defb 08eh	;947f   RETURN
	defb 000h
l40020_fin:

; Lee MAPTITLE: cuantos mapas hay y, de cada uno de los diez huecos, el nombre y la casilla del cuartel
l45000:	defw l45000_fin,45000		;9481   45000
	defb 09fh,03ah	;9485   CLS:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,050h,0c3h	;9487   ON ERROR GOTO 50000
	defb 000h
l45000_fin:
l45020:	defw l45020_fin,45020		;9491   45020
	defb 0b0h,020h,022h,04dh,041h,050h,054h,049h,054h,04ch,045h,022h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h	;9495   OPEN "MAPTITLE" FOR INPUT AS #2
	defb 000h
l45020_fin:
l45030:	defw l45030_fin,45030		;94ac   45030
	defb 085h,020h,023h,013h,02ch,052h,04fh	;94b0   INPUT #2,RO
	defb 000h
l45030_fin:
l45040:	defw l45040_fin,45040		;94b8   45040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah	;94bc   FOR I=1 TO 10
	defb 000h
l45040_fin:
l45050:	defw l45050_fin,45050		;94c7   45050
	defb 085h,020h,023h,013h,02ch,041h,024h,028h,049h,029h	;94cb   INPUT #2,A$(I)
	defb 000h
l45050_fin:
l45060:	defw l45060_fin,45060		;94d6   45060
	defb 085h,020h,023h,013h,02ch,058h,028h,049h,029h	;94da   INPUT #2,X(I)
	defb 000h
l45060_fin:
l45070:	defw l45070_fin,45070		;94e4   45070
	defb 085h,020h,023h,013h,02ch,059h,028h,049h,029h	;94e8   INPUT #2,Y(I)
	defb 000h
l45070_fin:
l45080:	defw l45080_fin,45080		;94f2   45080
	defb 083h,03ah	;94f6   NEXT:
	defb 0b4h,020h,023h,013h	;94f8   CLOSE #2
	defb 000h
l45080_fin:
l45090:	defw l45090_fin,45090		;94fd   45090
	defb 08eh	;9501   RETURN
	defb 000h
l45090_fin:

; Falta un fichero (error 53): no es un disco de mapas. Con cualquier otro error, el programa se para
l50000:	defw l50000_fin,50000		;9503   50000
	defb 08bh,020h,0e2h,0efh,00fh,035h,020h,0dah	;9507   IF ERR=53 THEN
	defb 020h,0a7h,020h,00eh,0b8h,088h	;950f    RESUME 35000
	defb 000h
l50000_fin:
l50010:	defw l50010_fin,50010		;9516   50010
	defb 090h	;951a   STOP
	defb 000h
l50010_fin:

; Lo mismo, cuando lo que falta es INI; con cualquier otro error, desde el principio
l51000:	defw l51000_fin,51000		;951c   51000
	defb 08bh,020h,0e2h,0efh,00fh,035h,020h,0dah	;9520   IF ERR=53 THEN
	defb 020h,0a7h,020h,00eh,0ach,08ah	;9528    RESUME 35500
	defb 000h
l51000_fin:
l51500:	defw l51500_fin,51500		;952f   51500
	defb 08ah,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h,022h	;9533   RUN "autoexec.bas"
	defb 000h
l51500_fin:

; Prueba a escribir: graba dos bytes en un fichero TEST y lo borra. Su ficha borrada sigue en el directorio del disco
l59000:	defw l59000_fin,59000		;9544   59000
	defb 095h,020h,0a6h,020h,089h,020h,00eh,06ch,0e8h	;9548   ON ERROR GOTO 59500
	defb 000h
l59000_fin:
l59010:	defw l59010_fin,59010		;9552   59010
	defb 0d0h,020h,022h,054h,045h,053h,054h,022h,02ch,00ch,03eh,0ddh,02ch,00ch,03fh,0ddh,02ch,00ch,03eh,0ddh	;9556   BSAVE "TEST",&HDD3E,&HDD3F,&HDD3E
	defb 000h
l59010_fin:
l59020:	defw l59020_fin,59020		;956b   59020
	defb 0d4h,020h,022h,054h,045h,053h,054h,022h	;956f   KILL "TEST"
	defb 000h
l59020_fin:
l59030:	defw l59030_fin,59030		;9578   59030
	defb 08eh	;957c   RETURN
	defb 000h
l59030_fin:

; El disco esta protegido: pide que se quite la proteccion y lo vuelve a probar
l59100:	defw l59100_fin,59100		;957e   59100
	defb 09fh,03ah	;9582   CLS:
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ah,03ah	;9584   LOCATE 10,10:
	defb 091h,020h,022h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,020h,0c6h,020h,0b6h,0b7h,0bah,0d0h,020h,0c3h,0deh,0b7h,0cfh,0beh,0ddh	;958c   PRINT "テ゛ィスケット ニ カキコミ テ゛キマセン !"
	defb 020h,021h,022h	;95a4
	defb 000h
l59100_fin:
;     No se puede escribir en el disquete!
l59110:	defw l59110_fin,59110		;95a8   59110
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00ch,03ah	;95ac   LOCATE 10,12:
	defb 091h,020h,022h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,020h,0c9h,020h,0bdh,0a8h,0afh,0c1h,020h,0a6h,022h	;95b4   PRINT "テ゛ィスケット ノ スィッチ ヲ"
	defb 000h
l59110_fin:
;     Pon la pestania del disquete
l59120:	defw l59120_fin,59120		;95c9   59120
	defb 0d8h,020h,00fh,00ah,02ch,00fh,00eh,03ah	;95cd   LOCATE 10,14:
	defb 091h,020h,022h,0b6h,0b7h,0bah,0d0h,020h,0b6h,0c9h,0b3h,020h,0c5h,020h,0bch,0deh,0aeh,0b3h,0c0h,0b2h,020h,0c6h,020h,0bch	;95d5   PRINT "カキコミ カノウ ナ シ゛ョウタイ ニ シタ アト "
	defb 0c0h,020h,0b1h,0c4h,020h,022h	;95ed
	defb 000h
l59120_fin:
;     en la posicion que deja escribir y despues
l59130:	defw l59130_fin,59130		;95f4   59130
	defb 0d8h,020h,00fh,00ah,02ch,00fh,010h,03ah	;95f8   LOCATE 10,16:
	defb 091h,020h,022h,048h,069h,074h,020h,052h,065h,074h,075h,072h,06eh,020h,04bh,065h,079h,020h,021h,022h	;9600   PRINT "Hit Return Key !"
	defb 000h
l59130_fin:
;     pulsa RETURN
l59140:	defw l59140_fin,59140		;9615   59140
	defb 08dh,020h,00eh,040h,09ch	;9619   GOSUB 40000
	defb 000h
l59140_fin:
l59150:	defw l59150_fin,59150		;961f   59150
	defb 08bh,020h,049h,024h,0f0h,0eeh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9623   IF I$<>CHR$(13) THEN
	defb 020h,00eh,004h,0e7h	;9631    59140
	defb 000h
l59150_fin:
l59160:	defw l59160_fin,59160		;9636   59160
	defb 089h,020h,00eh,078h,0e6h	;963a   GOTO 59000
	defb 000h
l59160_fin:

; El error 68 es el de disco protegido; con otro, desde el principio
l59500:	defw l59500_fin,59500		;9640   59500
	defb 08bh,020h,0e2h,0efh,00fh,044h,020h,0dah	;9644   IF ERR=68 THEN
	defb 020h,0a7h,020h,00eh,0dch,0e6h	;964c    RESUME 59100
	defb 000h
l59500_fin:
l59510:	defw l59510_fin,59510		;9653   59510
	defb 0a7h,020h,00eh,0fch,0e9h	;9657   RESUME 59900
	defb 000h
l59510_fin:
l59900:	defw l59900_fin,59900		;965d   59900
	defb 08ah,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h,022h	;9661   RUN "autoexec.bas"
	defb 000h
l59900_fin:

; CTRL+STOP: nada
l61000:	defw l61000_fin,61000		;9672   61000
	defb 08eh	;9676   RETURN
	defb 000h
l61000_fin:

; No hay mas lineas
	defw 00000h		;9678
