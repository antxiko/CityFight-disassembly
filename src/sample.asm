; City Fight (Pony, 1986) para MSX2: una prueba que no llama nadie, 19 lineas
; Es el fichero SAMPLE. El mismo programa, solo en texto: src/sample.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   I     lo que devuelve la rutina: no se mira

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Un programa de prueba que se quedo en el disco: ningun otro lo llama. Carga el codigo maquina, el rotulo, el mapa 2 y los terrenos
l5:	defw l5_fin,5		;8001   5
	defb 092h,020h,01ch,0f4h,001h,02ch,00ch,030h,0ddh	;8005   CLEAR 500,&HDD30
	defb 000h
l5_fin:
l6:	defw l6_fin,6		;800f   6
	defb 0cfh,020h,022h,070h,075h,074h,02eh,042h,049h,04eh,022h	;8013   BLOAD "put.BIN"
	defb 000h
l6_fin:
l10:	defw l10_fin,10		;801f   10
	defb 0c5h,020h,018h	;8023   SCREEN 7
	defb 000h
l10_fin:
l11:	defw l11_fin,11		;8027   11
	defb 0afh,020h,028h,011h,02ch,011h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,012h,02ch,042h,046h	;802b   LINE (0,0)-(511,211),1,BF
	defb 000h
l11_fin:
l12:	defw l12_fin,12		;8041   12
	defb 0d6h,020h,022h,06ch,06fh,067h,06fh,02eh,064h,061h,074h,022h,020h,0d9h,020h,028h,00fh,010h,02ch,013h,029h,02ch,011h,02ch	;8045   COPY "logo.dat" TO (16,2),0,PSET
	defb 0c2h	;805d
	defb 000h
l12_fin:
l13:	defw l13_fin,13		;805f   13
	defb 0d6h,020h,022h,06dh,061h,070h,032h,02eh,06dh,061h,070h,022h,020h,0d9h,020h,028h,01ch,048h,001h,02ch,011h,029h,02ch,011h	;8063   COPY "map2.map" TO (328,0),0,PSET
	defb 02ch,0c2h	;807b
	defb 000h
l13_fin:
l15:	defw l15_fin,15		;807e   15
	defb 0d6h,020h,022h,066h,06fh,06eh,074h,02eh,064h,061h,074h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,012h,02ch,0c2h	;8082   COPY "font.dat" TO (0,0),1,PSET
	defb 000h
l15_fin:

; La misma preparacion que en INI
l20:	defw l20_fin,20		;809b   20
	defb 097h,020h,0ddh,0efh,00ch,050h,0ddh	;809f   DEF USR=&HDD50
	defb 000h
l20_fin:
l40:	defw l40_fin,40		;80a7   40
	defb 0cfh,020h,022h,06dh,061h,070h,032h,02eh,064h,061h,074h,022h,02ch,053h	;80ab   BLOAD "map2.dat",S
	defb 000h
l40_fin:
l50:	defw l50_fin,50		;80ba   50
	defb 098h,020h,00ch,06ch,0ddh,02ch,00fh,01bh	;80be   POKE &HDD6C,27
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;80c7   60
	defb 098h,020h,00ch,06ah,0ddh,02ch,00fh,030h	;80cb   POKE &HDD6A,48
	defb 000h
l60_fin:

; Los recuadros de la pantalla, en azul
l100:	defw l100_fin,100		;80d4   100
	defb 0afh,020h,028h,00fh,00fh,02ch,00fh,088h,029h,0f2h,028h,01ch,010h,001h,02ch,00fh,0d3h,029h,02ch,015h,02ch,042h,046h	;80d8   LINE (15,136)-(272,211),4,BF
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80f0   110
	defb 0afh,020h,028h,01ch,02ch,001h,02ch,00fh,060h,029h,0f2h,028h,01ch,0ech,001h,02ch,00fh,0d3h,029h,02ch,015h,02ch,042h,046h	;80f4   LINE (300,96)-(492,211),4,BF
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;810d   120
	defb 0afh,020h,028h,00fh,0d6h,02ch,00fh,01eh,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,029h,029h,02ch,015h,02ch,042h,046h	;8111   LINE (214,30)-(310,41),4,BF
	defb 000h
l120_fin:
l130:	defw l130_fin,130		;8129   130
	defb 0afh,020h,028h,00fh,0d6h,02ch,00fh,02eh,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,041h,029h,02ch,015h,02ch,042h,046h	;812d   LINE (214,46)-(310,65),4,BF
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;8145   140
	defb 0afh,020h,028h,00fh,0d6h,02ch,00fh,046h,029h,0f2h,028h,01ch,036h,001h,02ch,00fh,051h,029h,02ch,015h,02ch,042h,046h	;8149   LINE (214,70)-(310,81),4,BF
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8161   150
	defb 0afh,020h,028h,01ch,048h,001h,02ch,00fh,054h,029h,0f2h,028h,01ch,0c1h,001h,02ch,00fh,054h,029h,02ch,015h	;8165   LINE (328,84)-(449,84),4
	defb 000h
l150_fin:

; Pinta la ventana y se queda ahi para siempre
l930:	defw l930_fin,930		;817b   930
	defb 049h,0efh,0ddh,028h,019h,029h	;817f   I=USR(8)
	defb 000h
l930_fin:
l999:	defw l999_fin,999		;8186   999
	defb 089h,020h,00eh,0e7h,003h	;818a   GOTO 999
	defb 000h
l999_fin:

; No hay mas lineas
	defw 00000h		;8190
