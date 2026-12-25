; City Fight (Pony, 1986) para MSX2: el resultado, 37 lineas
; Es el fichero END. El mismo programa, solo en texto: src/end.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     tus supervivientes
;   A()   los hombres que quedan en cada peloton propio
;   B     los supervivientes enemigos
;   B()   los hombres que quedan en cada peloton enemigo
;   BN    tus hombres retirados
;   EN    los enemigos retirados
;   FF    1 con trampas, 0 en combate real
;   FM    el numero del ultimo peloton enemigo
;   I     cuentas
;   I$    la tecla
;   MF    como ha acabado: 1 cuartel tomado, 2 el comandante se ha ido, 0 lo demas
;   P     0xDD50, donde lo ha dejado MAIN
;   SC    la puntuacion

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Un error: al titulo; CTRL+STOP, nada
l10:	defw l10_fin,10		;8001   10
	defb 092h,020h,01ch,058h,002h,02ch,00ch,02eh,0ddh,03ah	;8005   CLEAR 600,&HDD2E:
	defb 0ach,020h,041h,0f2h,054h	;800f   DEFINT A-T
	defb 000h
l10_fin:
l11:	defw l11_fin,11		;8015   11
	defb 095h,020h,090h,020h,08dh,020h,00eh,0ach,0eeh,03ah	;8019   ON STOP GOSUB 61100:
	defb 090h,020h,095h,03ah	;8023   STOP ON:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,048h,0eeh	;8027   ON ERROR GOTO 61000
	defb 000h
l11_fin:

; Lo que ha dejado MAIN en 0xDD50: como acabo, los pelotones enemigos, los hombres retirados de cada lado, el modo, y los que quedan en cada peloton
l20:	defw l20_fin,20		;8031   20
	defb 050h,0efh,00ch,050h,0ddh,03ah	;8035   P=&HDD50:
	defb 04dh,046h,0efh,0ffh,097h,028h,050h,029h,03ah	;803b   MF=PEEK(P):
	defb 046h,04dh,0efh,0ffh,097h,028h,050h,0f1h,012h,029h,03ah	;8044   FM=PEEK(P+1):
	defb 045h,04eh,0efh,0ffh,097h,028h,050h,0f1h,013h,029h,03ah	;804f   EN=PEEK(P+2):
	defb 042h,04eh,0efh,0ffh,097h,028h,050h,0f1h,014h,029h,03ah	;805a   BN=PEEK(P+3):
	defb 046h,046h,0efh,0ffh,097h,028h,050h,0f1h,015h,029h	;8065   FF=PEEK(P+4)
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8070   30
	defb 086h,020h,041h,028h,00fh,00bh,029h,02ch,042h,028h,046h,04dh,029h	;8074   DIM A(11),B(FM)
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;8082   40
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;8086   FORI=0TO11:
	defb 041h,028h,049h,029h,0efh,0ffh,097h,028h,050h,0f1h,016h,0f1h,049h,029h,03ah	;808e   A(I)=PEEK(P+5+I):
	defb 083h	;809d   NEXT
	defb 000h
l40_fin:
l50:	defw l50_fin,50		;809f   50
	defb 082h,049h,0efh,011h,0d9h,046h,04dh,03ah	;80a3   FORI=0TOFM:
	defb 042h,028h,049h,029h,0efh,0ffh,097h,028h,050h,0f1h,00fh,011h,0f1h,049h,029h,03ah	;80ab   B(I)=PEEK(P+17+I):
	defb 083h	;80bb   NEXT
	defb 000h
l50_fin:

; Pantalla de texto; los puntos, a cero
l100:	defw l100_fin,100		;80bd   100
	defb 0c5h,020h,011h,03ah	;80c1   SCREEN 0:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,048h,0eeh	;80c5   ON ERROR GOTO 61000
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80cf   110
	defb 0a0h,020h,00fh,028h	;80d3   WIDTH 40
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;80d8   120
	defb 053h,043h,0efh,011h	;80dc   SC=0
	defb 000h
l120_fin:

; Tomar el cuartel vale 1.000 puntos; que se vaya el comandante, 1.000 menos
l130:	defw l130_fin,130		;80e1   130
	defb 0d8h,020h,016h,02ch,013h,03ah	;80e5   LOCATE 5,2:
	defb 08bh,020h,04dh,046h,0efh,013h,020h,0dah	;80eb   IF MF=2 THEN
	defb 020h,053h,043h,0efh,053h,043h,0f2h,01ch,0e8h,003h,03ah	;80f3    SC=SC-1000:
	defb 091h,020h,022h,0b7h,0b6h,0ddh,020h,0cah,020h,0c6h,0ddh,0d1h,020h,0c4h,0c1h,0adh,0b3h,020h,0c3h,0deh,020h,0c4h,0b3h,0ceh	;80fe   PRINT "キカン ハ ニンム トチュウ テ゛ トウホ゛ウ !"
	defb 0deh,0b3h,020h,021h,022h	;8116
	defb 000h
l130_fin:
;     Ha desertado usted en plena mision!
l140:	defw l140_fin,140		;811c   140
	defb 08bh,020h,04dh,046h,0efh,012h,020h,0dah	;8120   IF MF=1 THEN
	defb 020h,053h,043h,0efh,053h,043h,0f1h,01ch,0e8h,003h,03ah	;8128    SC=SC+1000:
	defb 091h,020h,022h,0b7h,0b6h,0ddh,020h,0cah,020h,0d0h,0bah,0deh,0c4h,020h,0c6h,020h,0c6h,0ddh,0d1h,020h,0c0h,0afh,0beh,0b2h	;8133   PRINT "キカン ハ ミコ゛ト ニ ニンム タッセイ  !"
	defb 020h,020h,021h,022h	;814b
	defb 000h
l140_fin:
;     Ha cumplido usted la mision brillantemente!

; Supervivientes, muertos y retirados de cada bando. Cada muerto propio quita 20 puntos y cada enemigo los da. Los tuyos eran 56
l150:	defw l150_fin,150		;8150   150
	defb 041h,0efh,011h,03ah	;8154   A=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;8158   FOR I=0 TO 11:
	defb 041h,0efh,041h,0f1h,041h,028h,049h,029h,03ah	;8163   A=A+A(I):
	defb 083h	;816c   NEXT
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;816e   160
	defb 042h,0efh,011h,03ah	;8172   B=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,046h,04dh,03ah	;8176   FOR I=0 TO FM:
	defb 042h,0efh,042h,0f1h,042h,028h,049h,029h,03ah	;8181   B=B+B(I):
	defb 083h	;818a   NEXT
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;818c   170
	defb 0d8h,020h,00fh,00ah,02ch,016h,03ah	;8190   LOCATE 10,5:
	defb 091h,020h,022h,0beh,0b2h,0bfh,0deh,0ddh,0bch,0ach,020h,020h,020h,0bch,0ceh,0deh,0b3h,0bch,0ach,020h,020h,020h,020h,0beh	;8197   PRINT "セイソ゛ンシャ   シホ゛ウシャ    センセンリタ゛ツ";
	defb 0ddh,0beh,0ddh,0d8h,0c0h,0deh,0c2h,022h,03bh	;81af
	defb 000h
l170_fin:
;     Supervivientes / Muertos / Retirados del frente
l180:	defw l180_fin,180		;81b9   180
	defb 0d8h,020h,011h,02ch,018h,03ah	;81bd   LOCATE 0,7:
	defb 091h,020h,022h,0dch,0b6h,0deh,0b8h,0deh,0ddh,020h,03ah,022h,03bh,03ah	;81c3   PRINT "ワカ゛ク゛ン :";:
	defb 0d8h,020h,011h,02ch,01ah,03ah	;81d1   LOCATE 0,9:
	defb 091h,020h,022h,0c3h,0b7h,020h,0b8h,0deh,0ddh,020h,03ah,022h,03bh	;81d7   PRINT "テキ ク゛ン :";
	defb 000h
l180_fin:
;     Nuestras fuerzas:
;     Fuerzas enemigas:
l190:	defw l190_fin,190		;81e5   190
	defb 0d8h,020h,00fh,00ah,02ch,018h,03ah	;81e9   LOCATE 10,7:
	defb 091h,020h,041h,03bh,022h,0c6h,0ddh,022h,03bh,03ah	;81f0   PRINT A;"ニン";:
	defb 0d8h,020h,00fh,00ah,02ch,01ah,03ah	;81fa   LOCATE 10,9:
	defb 091h,020h,042h,03bh,022h,0c6h,0ddh,022h,03bh	;8201   PRINT B;"ニン";
	defb 000h
l190_fin:
;     hombres
;     hombres
l200:	defw l200_fin,200		;820b   200
	defb 0d8h,020h,00fh,015h,02ch,018h,03ah	;820f   LOCATE 21,7:
	defb 091h,020h,00fh,038h,0f2h,041h,0f2h,042h,04eh,03bh,022h,0c6h,0ddh,022h,03bh,03ah	;8216   PRINT 56-A-BN;"ニン";:
	defb 0d8h,020h,00fh,015h,02ch,01ah,03ah	;8226   LOCATE 21,9:
	defb 091h,020h,046h,04dh,0f3h,016h,0f1h,012h,0f2h,042h,0f2h,045h,04eh,03bh,022h,0c6h,0ddh,022h,03bh,03ah	;822d   PRINT FM*5+1-B-EN;"ニン";:
	defb 053h,043h,0efh,053h,043h,0f2h,028h,00fh,038h,0f2h,041h,0f2h,042h,04eh,029h,0f3h,00fh,014h,0f1h,028h,046h,04dh,0f3h,016h	;8241   SC=SC-(56-A-BN)*20+(FM*5+1-B-EN)*20
	defb 0f1h,012h,0f2h,042h,0f2h,045h,04eh,029h,0f3h,00fh,014h	;8259
	defb 000h
l200_fin:
;     hombres
;     hombres
l210:	defw l210_fin,210		;8265   210
	defb 0d8h,020h,00fh,01fh,02ch,018h,03ah	;8269   LOCATE 31,7:
	defb 091h,020h,042h,04eh,03bh,022h,0c6h,0ddh,022h,03bh,03ah	;8270   PRINT BN;"ニン";:
	defb 0d8h,020h,00fh,01fh,02ch,01ah,03ah	;827b   LOCATE 31,9:
	defb 091h,020h,045h,04eh,03bh,022h,0c6h,0ddh,022h,03bh	;8282   PRINT EN;"ニン";
	defb 000h
l210_fin:
;     hombres
;     hombres

; El veredicto: mas de 1.200, mas de 700, mas de 200, mas de -200, o menos; con una frase para el combate real y otra para el modo trampas
l220:	defw l220_fin,220		;828d   220
	defb 0d8h,020h,013h,02ch,00fh,00dh,03ah	;8291   LOCATE 2,13:
	defb 08bh,020h,053h,043h,0eeh,01ch,0b0h,004h,020h,0f6h,020h,046h,046h,0efh,011h,020h,0dah	;8298   IF SC>1200 AND FF=0 THEN
	defb 020h,091h,020h,022h,0c3h,0ddh,0bbh,0b2h,020h,0c3h,0b7h,020h,0c5h,020h,0bch,0b7h,020h,0c9h,0b3h,0d8h,0aeh,0b8h,020h,0c0h	;82a9    PRINT "テンサイ テキ ナ シキ ノウリョク タ゛ !";:
	defb 0deh,020h,021h,022h,03bh,03ah	;82c1
	defb 089h,020h,00eh,040h,001h	;82c7   GOTO 320
	defb 000h
l220_fin:
;     Manda usted como un genio!
l230:	defw l230_fin,230		;82cd   230
	defb 08bh,020h,053h,043h,0eeh,01ch,0b0h,004h,020h,0f6h,020h,046h,046h,0efh,012h,020h,0dah	;82d1   IF SC>1200 AND FF=1 THEN
	defb 020h,091h,020h,022h,0d5h,0b3h,0bch,0adh,0b3h,020h,0c5h,020h,0bch,0b7h,020h,0c9h,0b3h,0d8h,0aeh,0b8h,020h,0c0h,0deh,020h	;82e2    PRINT "ユウシュウ ナ シキ ノウリョク タ゛ カ゛";:
	defb 0b6h,0deh,022h,03bh,03ah	;82fa
	defb 089h,020h,00eh,040h,001h	;82ff   GOTO 320
	defb 000h
l230_fin:
;     Manda usted de forma excelente, pero...
l240:	defw l240_fin,240		;8305   240
	defb 08bh,020h,053h,043h,0eeh,01ch,0bch,002h,020h,0f6h,020h,046h,046h,0efh,011h,020h,0dah	;8309   IF SC>700 AND FF=0 THEN
	defb 020h,091h,020h,022h,0cbh,0bch,0deh,0aeh,0b3h,0c6h,020h,0d5h,0b3h,0bch,0adh,0b3h,020h,0c5h,020h,0bch,0b7h,020h,0c9h,0b3h	;831a    PRINT "ヒシ゛ョウニ ユウシュウ ナ シキ ノウリョク タ゛ !";:
	defb 0d8h,0aeh,0b8h,020h,0c0h,0deh,020h,021h,022h,03bh,03ah	;8332
	defb 089h,020h,00eh,040h,001h	;833d   GOTO 320
	defb 000h
l240_fin:
;     Manda usted de forma sobresaliente!
l250:	defw l250_fin,250		;8343   250
	defb 08bh,020h,053h,043h,0eeh,01ch,0bch,002h,020h,0f6h,020h,046h,046h,0efh,012h,020h,0dah	;8347   IF SC>700 AND FF=1 THEN
	defb 020h,091h,020h,022h,0bch,0b7h,020h,0c9h,0b3h,0d8h,0aeh,0b8h,020h,0cah,020h,0cfh,0b1h,020h,0cfh,0b1h,020h,0c0h,0deh,0b6h	;8358    PRINT "シキ ノウリョク ハ マア マア タ゛カ゛";:
	defb 0deh,022h,03bh,03ah	;8370
	defb 089h,020h,00eh,040h,001h	;8374   GOTO 320
	defb 000h
l250_fin:
;     No manda usted mal del todo, pero...
l260:	defw l260_fin,260		;837a   260
	defb 08bh,020h,053h,043h,0eeh,00fh,0c8h,020h,0f6h,020h,046h,046h,0efh,011h,020h,0dah	;837e   IF SC>200 AND FF=0 THEN
	defb 020h,091h,020h,022h,0d6h,0d8h,020h,0b2h,0afh,0bfh,0b3h,020h,0c9h,020h,0c4h,0deh,0d8h,0aeh,0b8h,020h,0a6h,020h,0d3h,0c4h	;838e    PRINT "ヨリ イッソウ ノ ト゛リョク ヲ モトム !";:
	defb 0d1h,020h,021h,022h,03bh,03ah	;83a6
	defb 089h,020h,00eh,040h,001h	;83ac   GOTO 320
	defb 000h
l260_fin:
;     Se le exige mas esfuerzo!
l270:	defw l270_fin,270		;83b2   270
	defb 08bh,020h,053h,043h,0eeh,00fh,0c8h,020h,0f6h,020h,046h,046h,0efh,012h,020h,0dah	;83b6   IF SC>200 AND FF=1 THEN
	defb 020h,091h,020h,022h,0c4h,0deh,0d8h,0aeh,0b8h,020h,0b6h,0deh,020h,0c0h,0d8h,0c5h,0b2h,020h,021h,022h,03bh,03ah	;83c6    PRINT "ト゛リョク カ゛ タリナイ !";:
	defb 089h,020h,00eh,040h,001h	;83dc   GOTO 320
	defb 000h
l270_fin:
;     Le falta esfuerzo!
l280:	defw l280_fin,280		;83e2   280
	defb 08bh,020h,053h,043h,0eeh,0f2h,00fh,0c8h,020h,0f6h,020h,046h,046h,0efh,011h,020h,0dah	;83e6   IF SC>-200 AND FF=0 THEN
	defb 020h,091h,020h,022h,04ch,06fh,077h,020h,0dah,0cdh,0deh,0d9h,020h,0c3h,0deh,020h,0dah,0ddh,0bch,0adh,0b3h,020h,0bch,0c3h	;83f7    PRINT "Low レヘ゛ル テ゛ レンシュウ シテ !";:
	defb 020h,021h,022h,03bh,03ah	;840f
	defb 089h,020h,00eh,040h,001h	;8414   GOTO 320
	defb 000h
l280_fin:
;     Practique en el nivel bajo!
l290:	defw l290_fin,290		;841a   290
	defb 08bh,020h,053h,043h,0eeh,0f2h,00fh,0c8h,020h,0f6h,020h,046h,046h,0efh,012h,020h,0dah	;841e   IF SC>-200 AND FF=1 THEN
	defb 020h,091h,020h,022h,0beh,0ddh,0ceh,0dfh,0b3h,020h,0a6h,020h,0b6h,0b4h,0c3h,0d0h,0c0h,0d7h,020h,03fh,022h,03bh,03ah	;842f    PRINT "センホ゜ウ ヲ カエテミタラ ?";:
	defb 089h,020h,00eh,040h,001h	;8446   GOTO 320
	defb 000h
l290_fin:
;     Y si cambia de tactica?
l300:	defw l300_fin,300		;844c   300
	defb 08bh,020h,046h,046h,0efh,011h,020h,0dah	;8450   IF FF=0 THEN
	defb 020h,091h,020h,022h,0bch,0deh,0afh,0beh,0ddh,020h,0dah,0cdh,0deh,0d9h,020h,0cah,020h,031h,030h,0c8h,0ddh,020h,0cah,0d4h	;8458    PRINT "シ゛ッセン レヘ゛ル ハ 10ネン ハヤイ!";:
	defb 0b2h,021h,022h,03bh,03ah	;8470
	defb 089h,020h,00eh,040h,001h	;8475   GOTO 320
	defb 000h
l300_fin:
;     Para el combate real le faltan diez anios!
l310:	defw l310_fin,310		;847b   310
	defb 091h,020h,022h,0c5h,0c6h,020h,0a6h,020h,0b6h,0ddh,0b6h,0deh,0b4h,0c3h,0b2h,0d9h,0c9h,0c0h,0deh,020h,03fh,022h,03bh	;847f   PRINT "ナニ ヲ カンカ゛エテイルノタ゛ ?";
	defb 000h
l310_fin:
;     En que esta usted pensando?

; Y una mas si se pasa de 700 con trampas
l320:	defw l320_fin,320		;8497   320
	defb 0d8h,020h,016h,02ch,00fh,00fh,03ah	;849b   LOCATE 5,15:
	defb 08bh,020h,046h,046h,0efh,012h,020h,0f6h,020h,053h,043h,0eeh,01ch,0bch,002h,020h,0dah	;84a2   IF FF=1 AND SC>700 THEN
	defb 020h,091h,020h,022h,0bch,0aeh,0beh,0ddh,020h,0b6h,0ddh,0c6h,0ddh,0b8h,0deh,020h,0c3h,0deh,0c9h,020h,0bch,0aeh,0b3h,0d8h	;84b3    PRINT "ショセン カンニンク゛ テ゛ノ ショウリ タ゛ヨ !";
	defb 020h,0c0h,0deh,0d6h,020h,021h,022h,03bh	;84cb
	defb 000h
l320_fin:
;     Al fin y al cabo, ha ganado haciendo trampas!

; Una tecla, y al titulo
l330:	defw l330_fin,330		;84d4   330
	defb 0d8h,020h,00fh,00ah,02ch,00fh,015h,03ah	;84d8   LOCATE 10,21:
	defb 091h,020h,022h,048h,069h,074h,020h,041h,06eh,079h,020h,04bh,065h,079h,020h,020h,020h,020h,020h,021h,022h,03bh	;84e0   PRINT "Hit Any Key     !";
	defb 000h
l330_fin:
;     Pulsa una tecla!
l340:	defw l340_fin,340		;84f7   340
	defb 049h,024h,0efh,0ech,03ah	;84fb   I$=INKEY$:
	defb 08bh,020h,049h,024h,0f0h,0eeh,022h,022h,020h,0dah	;8500   IF I$<>"" THEN
	defb 020h,00eh,054h,001h	;850a    340
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;850f   350
	defb 049h,024h,0efh,0ech,03ah	;8513   I$=INKEY$:
	defb 08bh,020h,049h,024h,0efh,022h,022h,020h,0dah	;8518   IF I$="" THEN
	defb 020h,00eh,05eh,001h	;8521    350
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;8526   360
	defb 08ah,020h,022h,041h,055h,054h,04fh,045h,058h,045h,043h,02eh,042h,041h,053h,022h	;852a   RUN "AUTOEXEC.BAS"
	defb 000h
l360_fin:

; No llega nadie
l370:	defw l370_fin,370		;853b   370   (no se llega nunca)
	defb 081h	;853f   END
	defb 000h
l370_fin:

; Un error: al titulo. CTRL+STOP: nada
l61000:	defw l61000_fin,61000		;8541   61000
	defb 08ah,020h,022h,041h,055h,054h,04fh,045h,058h,045h,043h,02eh,042h,041h,053h,022h	;8545   RUN "AUTOEXEC.BAS"
	defb 000h
l61000_fin:
l61010:	defw l61010_fin,61010		;8556   61010   (no se llega nunca)
	defb 081h	;855a   END
	defb 000h
l61010_fin:
l61100:	defw l61100_fin,61100		;855c   61100
	defb 08eh	;8560   RETURN
	defb 000h
l61100_fin:

; No hay mas lineas
	defw 00000h		;8562
