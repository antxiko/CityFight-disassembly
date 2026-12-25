# The program

It is five BASIC programs, **1,114 lines**. AUTOEXEC carries the title, the choice of map and the editor; INI, the questions; MAIN, the game; and END, the result. Nothing calls SAMPLE.

The explanation comes before each piece.


## AUTOEXEC.BAS


Keeps the memory from 0xDD2E up for the map's coordinates and number and for the machine code. CTRL+STOP does nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60</b> CLEAR 600,&amp;HDD2E:COLOR 15,1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>65</b> ON STOP GOSUB 61000:STOP ON</pre>

Disk errors go to 50000

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>70</b> ON ERROR GOTO 50000</pre>

The map names (A$) and where each enemy headquarters is (X, Y); the graphics screen is opened for writing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>75</b> DIM A$(10),X(10),Y(10),C(5)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>80</b> MAXFILES=2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>85</b> OPEN "GRP:" FOR OUTPUT AS #1</pre>

The colour of each kind of ground on the small map: plain black, woods green, river light blue, road red, building purple

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>90</b> C(1)=1:C(2)=2:C(3)=7:C(4)=6:C(5)=13</pre>

The title: TITLE-1 is loaded into page 1 while page 0 is shown; then it is shown while TITLE-2 goes into page 0. Then a wait of 8,000 loops; it cannot be skipped

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> SCREEN 0:CLS:COLOR 15,1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> SCREEN 7</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>120</b> SET PAGE 0,1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>130</b> COPY "TITLE-1" TO (0,0),1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>140</b> SET PAGE 1,0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>150</b> COPY "TITLE-2" TO (0,0),0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>160</b> SET PAGE 0,0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>170</b> FOR I=0 TO 8000:NEXT</pre>

The menu: 1, play a map from the disk; 2, the editor

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>200</b> SCREEN 0:CLS:WIDTH 80</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>210</b> LOCATE 10,10:PRINT "[1]  MAP LOAD"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>220</b> LOCATE 10,12:PRINT "[2]  MAP MAKE"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>230</b> LOCATE 14,14:PRINT "Push [1] or [2]"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>240</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>250</b> IF I$="1" THEN 30000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>260</b> IF I$="2" THEN 10000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>270</b> GOTO 240</pre>

The editor. Reads how many maps there are (RO) and tries writing to the disk. With 1 to 9 maps it goes straight to drawing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10000</b> GOSUB 45000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10010</b> GOSUB 59000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10020</b> IF RO&gt;0 AND RO&lt;10 THEN 11000</pre>

With ten maps (or none) it asks for a newly formatted disk

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10030</b> CLS:LOCATE 10,10:PRINT "コノ テ゛ィスケット ニハ コレ イシ゛ョウ Map Data カ゛ ハイリマセン !"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10040</b> LOCATE 10,12:PRINT "Format ヲ シタ アタラシイ テ゛ィスケット ヲ ヨウイ シテ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10050</b> LOCATE 10,14:PRINT "Drive [A] ニ セット シタ アト  Hit Return Key !"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10060</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10070</b> IF I$&lt;&gt;CHR$(13) THEN 10060</pre>

If the disk already has a MAPTITLE, asks whether to erase what is there

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10100</b> ON ERROR GOTO 10300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10110</b> OPEN "MAPTITLE" FOR INPUT AS #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10120</b> CLOSE #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10130</b> CLS:LOCATE 10,10:PRINT "コノ テ゛ィスケット ニハ ステ゛ニ DATA カ゛ ハイッテイマス"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10140</b> LOCATE 10,12:PRINT "ケシテ イイテ゛ス カ ? [Y] or [N]"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10150</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10160</b> IF I$="n" OR I$="N" THEN RUN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10170</b> IF I$="Y" OR I$="y" THEN 10500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10180</b> GOTO 10150</pre>

It had none: it can be used

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10300</b> RESUME 10500</pre>

Writes a new MAPTITLE: no maps, and ten slots named with 20 at signs and the headquarters at 0,0

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10500</b> OPEN "MAPTITLE" FOR OUTPUT AS #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10510</b> PRINT #2,0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10520</b> FOR I=1 TO 10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10530</b> PRINT #2,STRING$(20,64)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10540</b> PRINT #2,0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10550</b> PRINT #2,0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10560</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10570</b> CLOSE #2</pre>

SCREEN 7. From here a disk error stops the program: nothing catches it any more

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11000</b> SCREEN 7:ON ERROR GOTO 0</pre>

The key to the five kinds of ground

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11100</b> LINE (328,100)-(335,107),4,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11110</b> PSET (344,100):PRINT #1,"[1] ヘイチ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11120</b> LINE (328,110)-(335,117),2,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11130</b> PSET (344,110):PRINT #1,"[2] モ リ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11140</b> LINE (328,120)-(335,127),7,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11150</b> PSET (344,120):PRINT #1,"[3] カ ワ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11160</b> LINE (328,130)-(335,137),6,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11170</b> PSET (344,130):PRINT #1,"[4] ト゛ウロ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11180</b> LINE (328,140)-(335,147),13,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11190</b> PSET (344,140):PRINT #1,"[5] タテモノ"</pre>

The two grids: the large one, 36 x 36 squares, for drawing, and the small one, which will become the map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12000</b> FOR X=0 TO 36</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12020</b> IF X MOD 3=0 THEN LINE (328+(X \ 3)&#42;10,0)-(328+(X \ 3)&#42;10,84),4:GOTO 12040</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12030</b> LINE (20+X&#42;8,0)-(20+X&#42;8,180),4</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12040</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12100</b> FOR Y=0 TO 36</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12110</b> C=4</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12120</b> IF Y MOD 3=0 THEN C=15:LINE (328,(Y \ 3)&#42;7)-(448,(Y \ 3)&#42;7),4</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12130</b> LINE (20,Y&#42;5)-(308,Y&#42;5),C</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12140</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12200</b> FOR X=0 TO 36 STEP 3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12210</b> LINE (20+X&#42;8,0)-(20+X&#42;8,180),15</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12220</b> NEXT</pre>

Loads the empty map (INI.DAT, all plain) into the VRAM and explains the keys

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12290</b> PSET (20,200):PRINT #1,"     W   A   I   T   !"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12500</b> BLOAD "ini.dat",S</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12510</b> PSET (20,192):PRINT #1,"カーソル ハ [A],[W],[S],[Z] テ゛ 9 マス ,カーソル キーテ゛ 1 マス ウコ゛キマス"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12600</b> PSET (20,200):PRINT #1,"[1]-[5] ヲ オスト チケイ カ゛ キマリ ヲ ツケ Return キーテ゛ Map Make ハ END !"</pre>

The cursor at square 1,1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12900</b> AX=1:AY=1:BX=1:BY=1:GOTO 13330</pre>

The keys: RETURN finishes, 1 to 5 place ground, the cursor keys move one square and A, W, S, Z move nine

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13000</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13010</b> IF I$=CHR$(13) THEN 15000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13020</b> IF I$&gt;"0" AND I$&lt;"6" THEN 14000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13030</b> IF I$&gt;CHR$(27) AND I$&lt;CHR$(32) THEN 13100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13040</b> IF I$="S" OR I$="s" THEN AX=AX+9:GOTO 13200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13050</b> IF I$="A" OR I$="a" THEN AX=AX-9:GOTO 13200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13060</b> IF I$="W" OR I$="w" THEN AY=AY-9:GOTO 13200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13070</b> IF I$="Z" OR I$="z" THEN AY=AY+9:GOTO 13200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13090</b> GOTO 13000</pre>

One square

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13100</b> IF I$=CHR$(28) THEN AX=AX+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13110</b> IF I$=CHR$(29) THEN AX=AX-1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13120</b> IF I$=CHR$(30) THEN AY=AY-1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13130</b> IF I$=CHR$(31) THEN AY=AY+1</pre>

Without leaving the map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13200</b> IF AX&lt;1 THEN AX=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13210</b> IF AY&lt;1 THEN AY=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13220</b> IF AX&gt;36 THEN AX=36</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13230</b> IF AY&gt;36 THEN AY=36</pre>

Repaints the square being left with whatever is in the VRAM, and marks the new one in white

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13300</b> CC=VPEEK(&amp;HF000+(BY-1)&#42;36+BX-1)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13310</b> LINE ((BX-1)&#42;8+21,(BY-1)&#42;5+1)-(BX&#42;8+19,BY&#42;5-1),C(CC),BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13320</b> BX=AX:BY=AY</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13330</b> LINE ((BX-1)&#42;8+21,(BY-1)&#42;5+1)-(BX&#42;8+19,BY&#42;5-3),15,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13340</b> GOTO 13000</pre>

Places the ground: a strip in the large square, the number in the VRAM (0xF000) and three by two dots on the small map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14000</b> LINE ((AX-1)&#42;8+21,AY&#42;5-2)-(AX&#42;8+19,AY&#42;5-1),C(VAL(I$)),BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14010</b> VPOKE &amp;HF000+(AY-1)&#42;36+AX-1,VAL(I$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14020</b> JX=((AX-1) \ 3)&#42;10+329+((AX-1) MOD 3)&#42;3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14030</b> JY=((AY-1) \ 3)&#42;7+1+((AY-1) MOD 3)&#42;2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14040</b> LINE (JX,JY)-(JX+2,JY+1),C(VAL(I$)),BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14200</b> GOTO 13000</pre>

Save it? If not, back to the start

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15000</b> LINE (0,192)-(511,211),1,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15010</b> PSET (20,192):PRINT #1,"コノ Map ヲ SAVE シマスカ ?  [Y] or [N]"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15020</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15030</b> IF I$="y" OR I$="Y" THEN 15100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15040</b> IF I$="n" OR I$="N" THEN RUN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15050</b> GOTO 15020</pre>

Asks for the square of the enemy headquarters, X and Y, two digits: only the last two typed count

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15100</b> PSET (20,192):PRINT #1,"テキ ノ シレイフ゛ ハ ト゛コニ シマスカ ?        "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15110</b> PSET (60,200):PRINT #1,"X=":Q$="00"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15200</b> PSET (76,200):PRINT #1,Q$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15210</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15220</b> IF I$=CHR$(13) THEN 15300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15230</b> IF I$&lt;"0" OR I$&gt;"9" THEN 15210</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15240</b> Q$=RIGHT$(Q$+I$,2):GOTO 15200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15300</b> X=VAL(Q$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15310</b> PSET (108,200):PRINT #1,"Y=":Q$="00"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15400</b> PSET (124,200):PRINT #1,Q$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15410</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15420</b> IF I$=CHR$(13) THEN 15500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15430</b> IF I$&lt;"0" OR I$&gt;"9" THEN 15410</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15440</b> Q$=RIGHT$(Q$+I$,2):GOTO 15400</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15500</b> Y=VAL(Q$)</pre>

Checks that it is on the map. But it says AND where OR is needed: X = 0 is accepted if Y is 1 or more, and the other way round

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15505</b> IF X&lt;1 AND Y&lt;1 OR X&gt;36 OR Y&gt;36 THEN BEEP:LINE (0,192)-(511,211),1,BF:GOTO 15000</pre>

It cannot be in the river

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15510</b> IF VPEEK(&amp;HF000+(Y-1)&#42;36+X-1)=3 THEN BEEP:LINE (0,192)-(511,211),1,BF:GOTO 15100</pre>

Kept for the next free slot

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15520</b> X(RO+1)=X:Y(RO+1)=Y</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15550</b> LINE (0,192)-(511,211),1,BF</pre>

Saves the map twice: MAPn.DAT, the numbers (from the VRAM), and MAPn.MAP, the picture of the small map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16000</b> S$=STR$(RO+1)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16010</b> S$=RIGHT$(S$,LEN(S$)-1)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16030</b> C$="MAP"+S$+".DAT"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16040</b> BSAVE C$,&amp;HF000,&amp;HF510,S</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16130</b> C$="MAP"+S$+".MAP"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16140</b> COPY (328,0)-(449,84) TO C$</pre>

The name: up to 20 characters, padded with spaces

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17000</b> SCREEN 0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17110</b> LOCATE 10,5</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17200</b> INPUT "MAP ノ ナマエ ハ (20 モシ゛ イナイ !)   ";D$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17210</b> IF D$="" THEN 17200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17220</b> IF LEN(D$)&gt;20 THEN 17200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17230</b> D$=LEFT$(D$+"                     ",20)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17240</b> A$(RO+1)=D$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17260</b> RO=RO+1</pre>

Writes MAPTITLE again in full, with one more map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17500</b> OPEN "MAPTITLE" FOR OUTPUT AS #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17510</b> PRINT #2,RO</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17520</b> FOR I=1 TO 10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17530</b> PRINT #2,A$(I)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17540</b> PRINT #2,X(I)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17550</b> PRINT #2,Y(I)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17560</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17570</b> CLOSE #2</pre>

Play it now?

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18000</b> CLS</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18010</b> LOCATE 10,10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18020</b> PRINT "イマ ツクッタ Map テ゛ PLAY シマスカ ? [Y] or [N]"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18100</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18110</b> IF I$="y" OR I$="Y" THEN M=RO:GOTO 32000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18120</b> IF I$="N" OR I$="n" THEN RUN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18130</b> GOTO 18100</pre>

Choosing a map: the names, two by two, numbered from 0

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30000</b> GOSUB 45000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30010</b> SCREEN 7:ON ERROR GOTO 50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30090</b> IF RO&lt;1 THEN 35000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30100</b> FOR I=1 TO RO</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30110</b> PSET (40+((I-1) MOD 2)&#42;240,((I-1) \ 2)&#42;8)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30120</b> PRINT #1,"[";CHR$(47+I);"] ";A$(I)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30130</b> NEXT</pre>

Waits for a number

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30200</b> PSET (120,60):PRINT #1,"PUSH  [0] - [";CHR$(47+RO);"]"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30210</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30220</b> IF I$&lt;"0" OR I$&gt;CHR$(47+RO) THEN 30210</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30230</b> M=VAL(I$)+1:C$=RIGHT$(STR$(M),LEN(STR$(M))-1)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30240</b> PSET (120,60):PRINT #1,"                      "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30250</b> PSET (120,60):PRINT #1,A$(M)</pre>

Shows the small map (MAPn.MAP), loads the numbers into the VRAM and asks

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30300</b> B$="MAP"+C$+".MAP"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30310</b> COPY B$ TO (200,100)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30320</b> LINE (200,184)-(320,184),4</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30330</b> B$="MAP"+C$+".DAT"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30340</b> BLOAD B$,S</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30350</b> PSET (120,60):PRINT #1,"コレテ゛ Play ? [Y] or [N] or [M]=MENU"</pre>

Yes, no, or M for the menu. It also works with the keyboard in kana, where N, Y and M type ミ, ン and も

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30400</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30410</b> IF I$="n" OR I$="N" OR I$="ミ" THEN 30600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30420</b> IF I$="Y" OR I$="y" OR I$="ン" THEN 32000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30425</b> IF I$="m" OR I$="M" OR I$="も" THEN RUN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30430</b> GOTO 30400</pre>

No: wipes the small map and asks again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30600</b> PSET (120,60):PRINT #1,"                                   "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30610</b> LINE (200,100)-(320,184),1,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30620</b> GOTO 30200</pre>

Yes: leaves the headquarters square and the map number at 0xDD2E, 0xDD2F and 0xDD30, and checks that the disk can be written to

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32000</b> 'RUN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32010</b> POKE &amp;HDD2E,X(M)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32020</b> POKE &amp;HDD2F,Y(M)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32030</b> POKE &amp;HDD30,M</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32100</b> SCREEN 0:CLS</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32200</b> LOCATE 10,5:PRINT "W a i t    M o m e n t "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32250</b> GOSUB 59000</pre>

On to INI. If the disk does not have it, to 51000

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32900</b> ON ERROR GOTO 51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32990</b> RUN "INI"</pre>

A disk with no maps: asks for the right one and starts again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35000</b> SCREEN 0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35010</b> LOCATE 10,6:PRINT "コノ テ゛ィスケット ニハ Map Data カ゛ アリマセン"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35020</b> LOCATE 10,8:PRINT "タタ゛シイ テ゛ィスケット ヲ Drive [A] ニ イレタ アト"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35030</b> LOCATE 20,10:PRINT "Hit  Return  Key"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35100</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35110</b> IF I$&lt;&gt;CHR$(13) THEN 35100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35190</b> RUN</pre>

A disk without the program: asks for the right one and tries again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35500</b> SCREEN 0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35510</b> LOCATE 10,6:PRINT "コノ テ゛ィスケット ニハ Main Program カ゛ アリマセン"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35520</b> LOCATE 10,8:PRINT "タタ゛シイ テ゛ィスケット ヲ Drive [A] ニ イレタ アト"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35530</b> LOCATE 20,10:PRINT "Hit  Return  Key"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35600</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35610</b> IF I$&lt;&gt;CHR$(13) THEN 35600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35620</b> GOTO 32900</pre>

Waits for a key. Meanwhile it uses up random numbers, so each game comes out different depending on how long you take

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40000</b> I$=INKEY$:IF I$&lt;&gt;"" THEN 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40010</b> I$=INKEY$:DU=RND(1):IF I$="" THEN 40010</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40020</b> RETURN</pre>

Reads MAPTITLE: how many maps there are and, for each of the ten slots, the name and the headquarters square

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45000</b> CLS:ON ERROR GOTO 50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45020</b> OPEN "MAPTITLE" FOR INPUT AS #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45030</b> INPUT #2,RO</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45040</b> FOR I=1 TO 10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45050</b> INPUT #2,A$(I)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45060</b> INPUT #2,X(I)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45070</b> INPUT #2,Y(I)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45080</b> NEXT:CLOSE #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45090</b> RETURN</pre>

A file is missing (error 53): not a map disk. Any other error stops the program

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50000</b> IF ERR=53 THEN RESUME 35000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50010</b> STOP</pre>

The same when INI is what is missing; any other error starts from the beginning

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>51000</b> IF ERR=53 THEN RESUME 35500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>51500</b> RUN "autoexec.bas"</pre>

Tries writing: saves two bytes in a file called TEST and deletes it. Its deleted entry is still in the disk's directory

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59000</b> ON ERROR GOTO 59500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59010</b> BSAVE "TEST",&amp;HDD3E,&amp;HDD3F,&amp;HDD3E</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59020</b> KILL "TEST"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59030</b> RETURN</pre>

The disk is write-protected: asks for the tab to be changed and tries again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59100</b> CLS:LOCATE 10,10:PRINT "テ゛ィスケット ニ カキコミ テ゛キマセン !"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59110</b> LOCATE 10,12:PRINT "テ゛ィスケット ノ スィッチ ヲ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59120</b> LOCATE 10,14:PRINT "カキコミ カノウ ナ シ゛ョウタイ ニ シタ アト "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59130</b> LOCATE 10,16:PRINT "Hit Return Key !"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59140</b> GOSUB 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59150</b> IF I$&lt;&gt;CHR$(13) THEN 59140</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59160</b> GOTO 59000</pre>

Error 68 is the write-protect one; any other starts from the beginning

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59500</b> IF ERR=68 THEN RESUME 59100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59510</b> RESUME 59900</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59900</b> RUN "autoexec.bas"</pre>

CTRL+STOP: nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61000</b> RETURN</pre>

## INI


The author's label: "City Fight Main Program - 1 for MSX-2 ver.6/11, Computer Game System &amp; Program by Yasunori Tanioka"

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1</b> '&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2</b> '&#42;      City Fight       Main Program - 1  for M S X - 2     ver.6/11   &#42;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3</b> '&#42;                                                                      &#42;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4</b> '&#42;                Computer Game System  &amp;  Program                      &#42;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5</b> '&#42;                            by  Yasunori  Tanioka                     &#42;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>6</b> '&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;&#42;</pre>

Any error goes back to the title; CTRL+STOP does nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7</b> CLEAR 600,&amp;HDD2D:ON STOP GOSUB 62000:ON ERROR GOTO 62100:STOP ON</pre>

The map number left by AUTOEXEC

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>8</b> M=PEEK(&amp;HDD30):I$=RIGHT$(STR$(M),LEN(STR$(M))-1)</pre>

Loads the machine code

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>9</b> BLOAD "put.BIN"</pre>

The screen: the banner, the small map and, on page 1, the five ground tiles

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10</b> SCREEN 7:ON ERROR GOTO 62100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11</b> COLOR 15,1:LINE (0,0)-(511,211),4,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12</b> COPY "logo.dat" TO (16,2),0,PSET</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13</b> C$="MAP"+I$+".MAP":COPY C$ TO (328,0),0,PSET</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14</b> LINE (328,84)-(448,84),4</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15</b> COPY "font.dat" TO (0,0),1,PSET</pre>

The map to the VRAM (0xF000), and where the window goes: column 48, line 27

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>52</b> DEF USR=&amp;HDD50</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>54</b> C$="MAP"+I$+".DAT":BLOAD C$,S</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56</b> POKE &amp;HDD6C,27</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58</b> POKE &amp;HDD6A,48</pre>

The black panels and the first view: square 1,1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60</b> LINE (15,136)-(246,211),1,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>62</b> LINE (250,96)-(492,211),1,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>64</b> LINE (214,30)-(310,41),1,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>66</b> LINE (214,46)-(310,65),1,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>68</b> LINE (214,70)-(310,81),1,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>72</b> I=USR(8)</pre>

A notice: in cheat mode, the / key on the numeric keypad helps

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>90</b> MAXFILES=2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> OPEN "grp:" FOR OUTPUT AS #1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> PSET (258,104):PRINT #1,"カンニンク゛ モート゛ テ゛ハ":PSET (258,112):PRINT #1,"メイレイ ノ トキ ニ":PSET (258,120):PRINT #1,"テン キー ノ [/] キー ヲ オシテ !"</pre>

The tables. A is your twelve squads and B up to 25 enemy ones, with ten values each: 0 full load, 1 loads left, 2 pinned (1 by losses, 2 by order), 3 order, 4 men, 5 and 6 square, 7 enemies in the same square, 8 actions used, 9 seen by the other side

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60606</b> DEFINT A-T</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60607</b> DIM A(11,9),B(24,9),A$(11),B$(24),C$(4),D(11),E(24),F(12,1),BC(5),CC(7)</pre>

BC turns a kind of ground into a colour number, and CC that into a colour: plain black, woods green, river light blue, road red, building purple; yours go in white and the enemy in blue

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60609</b> BC(1)=0:BC(2)=4:BC(3)=5:BC(4)=2:BC(5)=3:CC(0)=1:CC(1)=4:CC(2)=6:CC(3)=13:CC(4)=2:CC(5)=7:CC(6)=10:CC(7)=15</pre>

Your twelve, all with 10 loads: the commander (a single man), nine rifle squads and two machine-gun squads, of five men

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60610</b> FOR I=0 TO 11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60611</b> A(I,0)=10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60612</b> A(I,1)=10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60613</b> A(I,2)=0:A(I,3)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60614</b> A(I,4)=5:A$(I)="シャケ゛キ "+CHR$(48+I):IF I=0 THEN A(I,4)=1:A$(I)="シキカン"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60615</b> IF I&gt;9 THEN A$(I)="キカンシ゛ュウ "+CHR$(48+I-9)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60616</b> NEXT</pre>

The names of the orders, as shown in the list

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60617</b> FOR I=0 TO 4:READ C$(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60618</b> DATA " ナ シ  ","サクテキ  ","ケイカイ  ","キョウコウ ","シャケ゛キ "</pre>

First question: do obstacles block the line of fire? No, half or fully

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60620</b> PSET (24,140),0:PRINT #1,"シセン・シャセン  ハ ? "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60621</b> PSET (24,150),0:PRINT #1,"N=ナシ, M=50%, Y=イレル"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60622</b> GOSUB 60678</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60623</b> IF I$="N" OR I$="n" THEN LD=0:GOTO 60627</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60624</b> IF I$="Y" OR I$="y" THEN LD=2:GOTO 60627</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60625</b> IF I$="M" OR I$="m" THEN LD=1:GOTO 60627</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60626</b> GOTO 60622</pre>

Second: cheating (you can look at the enemy) or real combat. ZZ is how likely you are to be seen when firing as a group: 60 or 85 in a hundred

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60627</b> PSET (24,140),0:PRINT #1,"ケ゛ーム レヘ゛ル ハ ? "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60628</b> PSET (24,150),0:PRINT #1,"L=カンニンク゛ , H=シ゛ッセン"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60629</b> GOSUB 60678</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60630</b> IF I$="L" OR I$="l" THEN FF=1:ZZ=.6:GOTO 60636</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60631</b> IF I$="H" OR I$="h" THEN FF=0:ZZ=.85:GOTO 60633</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60632</b> GOTO 60629</pre>

Real combat only: thirteen mines, each near square 12,8 (six in ten) or 27,18, at most seven away

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60633</b> FOR I=0 TO 12:J=12:K=8:IF RND(1)&gt;.6 THEN J=27:K=18</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60634</b> F(I,0)=INT(RND(1)&#42;15-7)+J:F(I,1)=INT(RND(1)&#42;15-7)+K</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60635</b> NEXT</pre>

Third: the enemy level, 1 to 9. He will have 5 squads plus two per level, and sometimes one more, not counting the commander

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60636</b> PSET (24,140),0:PRINT #1,"テキ ノ レヘ゛ル ハ ? "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60637</b> PSET (24,150),0:PRINT #1,"1=Low , 9=High 1-9"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60638</b> GOSUB 60678</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60639</b> IF I$&lt;"1" OR I$&gt;"9" THEN 60638</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60640</b> FL=VAL(I$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60641</b> FM=5+2&#42;FL+INT(RND(1)&#42;2)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60642</b> GOSUB 60681</pre>

About two in three will be riflemen; the rest, machine guns

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60643</b> K=INT(FM&#42;2/3)+INT(RND(1)&#42;5-2):IF K&lt;1 THEN K=1 ELSE IF K&gt;FM THEN K=FM-1</pre>

The enemy squads: number 0 is the commander

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60644</b> FOR I=0 TO FM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60645</b> B(I,0)=10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60646</b> B(I,1)=10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60647</b> B(I,2)=0:B(I,3)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60648</b> B(I,4)=5:B$(I)="シャケ゛キ "+CHR$(64+I):IF I=0 THEN B(I,4)=1:B$(I)="シキカン"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60649</b> IF I&gt;K THEN B$(I)="キカンシ゛ュウ "+CHR$(64+I-K)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60650</b> NEXT</pre>

Fourth: how you go in. 1 concentrated, 2 by parachute, 3 infiltrated

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60651</b> GOSUB 60681:PSET (24,140),0:PRINT #1,"[1]シュウチュウ,[2]クウテイ,[3]シントウ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60652</b> GOSUB 60678:IF I$&lt;"1" OR I$&gt;"3" THEN 60652</pre>

Paratroopers land from row 25 down; infiltrators, from 31

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60653</b> GOSUB 60681:IF I$="1" THEN 60665</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60654</b> IF I$="3" THEN J=31:GOTO 60656</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60655</b> J=25</pre>

A random square, between columns 7 and 30. If it is not river, there it stays

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60656</b> FOR I=0 TO 11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60657</b> Y=INT(RND(1)&#42;(37-J))+J:X=INT(RND(1)&#42;24+7)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60658</b> IF VPEEK(&amp;HF000+(Y-1)&#42;36+X-1)&lt;&gt;3 THEN A(I,5)=X:A(I,6)=Y:GOTO 60664</pre>

In the river, infiltrators simply try again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60659</b> IF I$="3" THEN 60657</pre>

Paratroopers do not: the enemy may see them and, half the time, a man is lost; then they drop again. The commander, who is alone, may die before the start

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60660</b> IF Y&lt;34 AND RND(1)&lt;ZZ THEN A(I,9)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60661</b> IF RND(1)&gt;.5 THEN 60657</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60662</b> PSET (24,140),0:PRINT #1,A$(I);" ニ ヒカ゛イ !":A(I,4)=A(I,4)-1:BEEP:GOSUB 60681:GOSUB 60681</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60663</b> IF A(I,4)&lt;1 THEN FOR K=0 TO 9:A(I,K)=0:NEXT:GOTO 60664 ELSE 60657</pre>

The next one

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60664</b> NEXT:GOTO 60669</pre>

Concentrated: bottom right, each in a fixed place

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60665</b> FOR I=0 TO 11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60666</b> READ A(I,5),A(I,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60667</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60668</b> DATA 31,34,32,34,33,34,31,35,32,35,33,35,32,36,33,36,34,34,35,34,35,35,36,36</pre>

The enemy: his commander at the headquarters; the first four squads at most one square away; and the others at random between squares 10 and 27, never in the river

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60669</b> TU=0:MX=PEEK(&amp;HDD2E):MY=PEEK(&amp;HDD2F):MF=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60670</b> FOR I=0 TO FM:IF I=0 THEN X=MX:Y=MY:GOTO 60674</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60671</b> IF I&lt;5 THEN X=INT(RND(1)&#42;3)-1+MX:Y=INT(RND(1)&#42;3)-1+MY:GOTO 60673</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60672</b> X=INT(RND(1)&#42;18)+10:Y=INT(RND(1)&#42;18)+10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60673</b> IFVPEEK(&amp;HF000+(Y-1)&#42;36+X-1)=3 THEN 60672</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60674</b> B(I,5)=X:B(I,6)=Y</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60675</b> NEXT</pre>

Draws the bottom right window and the white dots of your squads

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60676</b> HX=10:HY=10:IX=8:IY=8:GOSUB 60745:EF=1:GOSUB 60696:EF=0</pre>

Saves everything in DATA, tells where the enemy headquarters is and goes on to MAIN

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60677</b> GOSUB 61000:PSET (16,140),0:PRINT #1,"Loading Main Program":PSET (16,156):PRINT #1,"テキ シレイフ゛ ハ":PSET (16,164):PRINT #1,"X=";MX;" Y=";MY:RUN "MAIN"</pre>

Waits for a key, using up random numbers, and beeps

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60678</b> I$=INKEY$:IF I$&lt;&gt;"" THEN 60678</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60679</b> I$=INKEY$:DU=RND(1):IF I$="" THEN 60679</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60680</b> BEEP:RETURN</pre>

Wipes the message panel

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60681</b> LINE (15,136)-(246,211),1,BF:RETURN</pre>

The window: its frame on the small map, the coordinates, the ground (with the machine code) and on top your squads, with their letter, and the enemies seen, with an asterisk

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60682</b> IF HX=IX AND HY=IY THEN 60687 ELSE LINE (328+(IX-1)&#42;10,(IY-1)&#42;7)-(358+(IX-1)&#42;10,21+(IY-1)&#42;7),4,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60683</b> LINE (328+(HX-1)&#42;10,(HY-1)&#42;7)-(358+(HX-1)&#42;10,21+(HY-1)&#42;7),15,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60684</b> PSET (218,47),0:PRINT #1,USING "X= ##ー##";(HX-1)&#42;3+1,(HX-1)&#42;3+9</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60685</b> PSET (218,57),0:PRINT #1,USING "Y= ##ー##";(HY-1)&#42;3+1,(HY-1)&#42;3+9</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60686</b> POKE &amp;HDD6F,(HY-1)&#42;3+1:POKE &amp;HDD6E,(HX-1)&#42;3+1:DEF USR=&amp;HDD50:DU=USR(8)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60687</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60688</b> FOR J1=0 TO 11:IF A(J1,4)&lt;1 THEN 60690</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60689</b> GG=J1:GOSUB 60753</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60690</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60691</b> FOR J1=0 TO FM:IF B(J1,4)&lt;1 OR B(J1,9)&lt;&gt;1 THEN 60694</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60692</b> IF B(J1,5)&lt;KX OR B(J1,5)&gt;KX+8 OR B(J1,6)&lt;KY OR B(J1,6)&gt;KY+8 THEN 60694</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60693</b> PSET ((B(J1,5)-(HX-1)&#42;3-1)&#42;16+48,(B(J1,6)-(HY-1)&#42;3-1)&#42;12+27),0:PRINT #1,"&#42;"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60694</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60695</b> RETURN</pre>

The white dots of your squads on the small map. INI only uses this much

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60696</b> FOR LO=0 TO 11:IF A(LO,4)&lt;1 THEN 60699</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60697</b> LX=A(LO,5):LY=A(LO,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60698</b> LC=7:GOSUB 60729</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60699</b> NEXT:IF EF=1 THEN RETURN</pre>

The help, the same as in MAIN. Never reached in INI: the only call sets EF to 1 and returns before

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60700</b> IF FF=0 THEN 60705</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60701</b> FOR LO=0 TO FM:IF B(LO,4)&lt;1 THEN 60704</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60702</b> LX=B(LO,5):LY=B(LO,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60703</b> LC=1:GOSUB 60729</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60704</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60705</b> PSET (214,32),0:PRINT #1,"Hit Ret Key!"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60706</b> OO=-1:FOR OI=11 TO 0 STEP -1:IF A(OI,4)&gt;0 THEN OO=OI</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60707</b> NEXT:IF OO=-1 THEN RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60708</b> J$=INKEY$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60709</b> IF J$=CHR$(13) THEN 60722</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60710</b> IF J$&gt;"@" AND J$&lt;"M" THEN IF A(ASC(J$)-65,4)&gt;0 THEN OO=ASC(J$)-65</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60711</b> IF J$&gt;CHR$(96) AND J$&lt;"m" THEN IF A(ASC(J$)-97,4)&gt;0 THEN OO=ASC(J$)-97</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60712</b> PSET (300,OO&#42;8+96),0:COLOR 7:PRINT #1,CHR$(OO+65)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60713</b> OX=A(OO,5):OY=A(OO,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60714</b> OC=VPEEK(&amp;HF000+(OY-1)&#42;36+OX-1):IF OC=1 THEN OC=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60715</b> OX=((OX-1) \ 3)&#42;10+((OX-1) MOD 3)&#42;3+328</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60716</b> OY=((OY-1) \ 3)&#42;7+((OY-1) MOD 3)&#42;2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60717</b> LINE (OX,OY)-(OX+2,OY+1),CC(OC),BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60718</b> FOR OI=0 TO 15:NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60719</b> PSET (300,OO&#42;8+96),0:COLOR15:PRINT #1,CHR$(OO+65)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60720</b> LINE (OX,OY)-(OX+2,OY+1),15,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60721</b> GOTO 60708</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60722</b> LINE(214,30)-(310,41),1,BF:IF FF=0 THEN 60727</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60723</b> FOR LO=0 TO FM:IF B(LO,4)&lt;1 OR B(LO,9)=1 THEN 60726</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60724</b> LX=B(LO,5):LY=B(LO,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60725</b> GOSUB 60728</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60726</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60727</b> GOSUB 60733:RETURN</pre>

A dot (three by two) on the small map, in the colour of the ground or of LC

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60728</b> LC=BC(VPEEK(&amp;HF000+(LY-1)&#42;36+LX-1))</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60729</b> LX=((LX-1) \ 3)&#42;10+((LX-1) MOD 3)&#42;3+329</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60730</b> LY=((LY-1) \ 3)&#42;7+((LY-1) MOD 3)&#42;2+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60731</b> LINE (LX,LY)-(LX+2,LY+1),CC(LC),BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60732</b> RETURN</pre>

The turn, the points and the list entries: repeated from MAIN, and unused here

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60733</b> LINE (214,30)-(310,41),4,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60734</b> PSET (218,32),0:PRINT #1,USING " Turn ###";TU</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60735</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60736</b> LINE (214,70)-(310,81),4,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60737</b> PSET (218,72),0:PRINT #1,USING "Point ### ";MP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60738</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60739</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60740</b> PSET (312,DU&#42;8+96),0:PRINT #1,USING "&amp;       &amp;";A$(DU)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60741</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60742</b> PSET (473,DU&#42;8+96),0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60743</b> PRINT #1,USING ":##";A(DU,1):RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60744</b> PSET (382,DU&#42;8+96),0:PRINT #1,USING "X=##:Y=##";A(DU,5),A(DU,6):RETURN</pre>

Moves the window without leaving the map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60745</b> IF HX&lt;1 THEN HX=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60746</b> IF HY&lt;1 THEN HY=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60747</b> IF HX&gt;10 THEN HX=10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60748</b> IF HY&gt;10 THEN HY=10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60749</b> KX=(HX-1)&#42;3+1:KY=(HY-1)&#42;3+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60750</b> GOSUB 60682</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60751</b> IX=HX:IY=HY</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60752</b> RETURN</pre>

The letter of one of your squads, on the small map and in the window

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60753</b> G$=CHR$(65+GG)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60754</b> LX=A(GG,5):LY=A(GG,6):LC=7:GOSUB 60729</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60755</b> IF A(GG,5)&lt;KX OR A(GG,5)&gt;KX+8 OR A(GG,6)&lt;KY OR A(GG,6)&gt;KY+8 THEN 60757</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60756</b> PSET ((A(GG,5)-(HX-1)&#42;3-1)&#42;16+56,(A(GG,6)-(HY-1)&#42;3-1)&#42;12+31),0:PRINT #1,G$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60757</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60758</b> RETURN</pre>

Writes DATA: the tables and the settings, one number per line. It is the only way to hand them to MAIN; it is not a saved game you can come back to

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61000</b> ON ERROR GOTO 62100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61250</b> OPEN "data" FOR OUTPUT AS #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61260</b> GOSUB 61300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61270</b> CLOSE #2:ON ERROR GOTO 0:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61300</b> FOR I=0 TO 11:FOR J=0 TO 9:PRINT #2,A(I,J):NEXT:PRINT #2,D(I):PRINT #2,A$(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61310</b> FOR I=0 TO 24:FOR J=0 TO 9:PRINT #2,B(I,J):NEXT:PRINT #2,E(I):PRINT #2,B$(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61320</b> FOR I=0 TO 12:FOR J=0 TO 1:PRINT #2,F(I,J):NEXT:NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61330</b> FOR I=0 TO 4:PRINT #2,C$(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61340</b> FOR I=0 TO 5:PRINT #2,BC(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61350</b> PRINT #2,LD:PRINT #2,FF:PRINT #2,ZZ:PRINT #2,FL:PRINT #2,FM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61360</b> FOR I=0 TO 7:PRINT #2,CC(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61370</b> PRINT #2,HY:PRINT #2,HX</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61490</b> RETURN</pre>

Nobody gets here

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61800</b> STOP</pre>

CTRL+STOP: nothing. An error: to the title

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>62000</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>62100</b> RUN "autoexec.bas"</pre>

## MAIN


The tables, as in INI. Any error goes back to the title; CTRL+STOP does nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5</b> CLEAR 600,&amp;HDD2E:DEFINTA-T:ON STOP GOSUB 61100:STOP ON</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>6</b> OPEN"GRP:"FOROUTPUTAS#1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10</b> DIMA(11,9),B(24,9),A$(11),B$(24),C$(4),D(11),E(24),F(12,1),BC(5),CC(7)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20</b> ONERRORGOTO61000</pre>

Reads DATA and picks up the square of the enemy headquarters

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>70</b> OPEN"data"FORINPUTAS#2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> FORI=0TO11:FORJ=0TO9:INPUT#2,A(I,J):NEXT:INPUT#2,D(I):INPUT#2,A$(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> FORI=0TO24:FORJ=0TO9:INPUT#2,B(I,J):NEXT:INPUT#2,E(I):INPUT#2,B$(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>120</b> FORI=0TO12:FORJ=0TO1:INPUT#2,F(I,J):NEXT:NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>130</b> FORI=0TO4:INPUT#2,C$(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>140</b> FORI=0TO5:INPUT#2,BC(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>150</b> INPUT#2,LD:INPUT#2,FF:INPUT#2,ZZ:INPUT#2,FL:INPUT#2,FM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>160</b> FORI=0TO7:INPUT#2,CC(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>170</b> INPUT#2,HY:INPUT#2,HX</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>200</b> CLOSE#2:IX=HX:IY=HY</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>210</b> MX=PEEK(&amp;HDD2E):MY=PEEK(&amp;HDD2F)</pre>

Wipes the messages and goes to count the points of the first turn

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>300</b> GOSUB 51000:GOTO7000</pre>

THE TURN BEGINS: the squad list

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1000</b> GOSUB52000:GOSUB55000</pre>

Your squads, one by one. Pinned ones cannot be given orders

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1010</b> FORI=0TO11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1020</b> IFA(I,4)&lt;1THEN1200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1030</b> IFA(I,2)=0THEN1070</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1040</b> GOSUB51000:PSET(16,140):PRINT#1,A$(I);"ハ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1050</b> PSET(16,148):PRINT#1,"クキ゛ツ゛ケテ゛ メイレイテ゛キマセン!";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1060</b> BEEP:GOSUB52500:GOSUB51000:GOTO1200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1070</b> PSET(266,I&#42;8+96):PRINT#1,USING"&amp;       &amp;";A$(I)</pre>

The order: 0 none, 1 search, 2 guard and move, 3 advance, 4 fire, 5 take cover. / shows the help, and the cursor keys move the window

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1100</b> PSET(16,140):PRINT#1,A$(I);:PRINT#1,"ニ タイスル メイレイハ?";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1110</b> PSET(16,156):PRINT#1,"[0]ナシ,[1]サクテキ,[2]ケイカイイト゛ウ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1120</b> PSET(16,164):PRINT#1,"[3]キョウコウ,[4]シャケ゛キ,[5]クキ゛ツ゛ケ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1130</b> GOSUB56900:GOSUB56000:IFI$&lt;"/"ORI$&gt;"5"THEN1130</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1135</b> IFI$="/" THENGOSUB58000:GOTO1130</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1140</b> IFI$="5" THENA(I,2)=2:A(I,3)=0:GOTO1200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1150</b> A(I,3)=VAL(I$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1200</b> DU=I:GOSUB55500:GOSUB60900:NEXT</pre>

The enemy's orders. First he counts how many of yours are left (J2) and how many he sees (J1)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1210</b> GOSUB51000:GOSUB52000:GOSUB55000:GOSUB59100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1220</b> PSET(24,156):PRINT#1,"テキノ メイレイ!";:BEEP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1300</b> J1=0:J2=0:FORI=0TO11:IFA(I,4)&lt;1THEN1302</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1301</b> J2=J2+1:IFA(I,9)=1THENJ1=J1+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1302</b> NEXT</pre>

Pinned or dead ones get none

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1304</b> FORI=0TOFM:IFB(I,2)&lt;&gt;0ORB(I,4)&lt;1THENB(I,3)=0:GOTO1490</pre>

The enemy commander always fires; and if he sees more than half of yours, they all do

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1305</b> IFI=0ORJ1&gt;J2/2THENB(I,3)=4:GOTO1490</pre>

From squad 6 on, if yours have seen it, half the time it goes for one of your twelve, picked at random even if dead

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1306</b> IFI&gt;5ANDB(I,9)=1ANDRND(1)&gt;.5THENB(I,3)=3:B(I,0)=-10&#42;(INT(RND(1)&#42;12)+1):GOTO1490</pre>

With three men or more (or four, on the toss of a coin): it fires if it has been seen or has had someone in its square; if not, fire or search on the toss of a coin

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1310</b> IFB(I,4)&gt;2+INT(RND(1)&#42;2)THENIFB(I,7)=1ORB(I,9)=1ORRND(1)&gt;.5THENB(I,3)=4:GOTO1490ELSEB(I,3)=1:GOTO1490</pre>

With few men left, it looks for the nearest companion with three or more. The Y distance is wrong: it adds the two instead of subtracting, so it comes out too long and the one further up wins

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1320</b> L=100:K=-1:FORJ=0TOFM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1330</b> IFJ=I ORB(J,4)&lt;3THEN1390</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1340</b> M=ABS(B(I,5)-B(J,5))+ABS(B(I,6)+B(J,6)):IFM&lt;L THENL=M:K=J</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1390</b> NEXT</pre>

If no such companion is left, it flees upwards

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1400</b> IFK=-1THENB(I,0)=-1:B(I,3)=3:GOTO1490</pre>

If it comes out far, it takes cover; if not, it goes to join it. The destination is written over the "full load" value

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1410</b> IFL&gt;10+INT(RND(1)&#42;10)THENB(I,3)=0:B(I,2)=2:GOTO1490</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1420</b> B(I,3)=3:B(I,0)=K</pre>

The next one

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1490</b> NEXT</pre>

THE ACTIONS: one of yours and one of the enemy's, in turns, until both run out of points

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1900</b> GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2000</b> IFMP&lt;1ANDTP&lt;1THEN3000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2010</b> IFMP&lt;1THEN2500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2100</b> GOSUB10000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2500</b> IFTP&lt;1THEN2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2510</b> GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2520</b> PSET(24,156):PRINT#1,"テキ サクセン!";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2600</b> GOSUB15000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2650</b> GOSUB51000</pre>

Again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2990</b> GOTO2000</pre>

END OF THE TURN. Your squads sharing a square with an enemy: you are told, and both are marked

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3000</b> FORI=0TO11:K=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3010</b> IFA(I,4)&lt;1THEN3490</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3020</b> FORJ=0TOFM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3030</b> IFB(J,4)&lt;1 THEN3390</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3100</b> IFA(I,5)&lt;&gt;B(J,5)THEN3390</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3110</b> IFA(I,6)&lt;&gt;B(J,6)THEN3390</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3120</b> IFK&lt;&gt;0THEN3150ELSEBEEP:PSET(16,140):PRINT#1,A$(I);"ト オナシ゛スクェアニ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3130</b> PSET(16,148):PRINT#1,"テキフ゛タイ アリ!";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3140</b> GOSUB52500:GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3150</b> A(I,7)=1:B(J,7)=1:K=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3390</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3490</b> NEXT</pre>

Ammunition is refilled by itself, but only for squads at exactly zero. Anything below zero is never refilled

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4000</b> GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4010</b> FORI=0TO11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4015</b> IFA(I,4)&lt;1ORA(I,1)&lt;&gt;0THEN4490</pre>

Always true: ammunition is zero here

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4020</b> IFA(I,1)&lt;4THEN4040</pre>

One in two would fail, but this is never reached

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4030</b> IFRND(1)&gt;.5THEN4300</pre>

Ammunition is refilled by itself, but only for squads at exactly zero. Anything below zero is never refilled

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4040</b> A(I,1)=A(I,0)</pre>

The message

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4050</b> BEEP:PSET(16,156):PRINT#1,A$(I);"タ゛ンヤクホキュウ セイコウ!";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4060</b> PSET(418,I&#42;8+96):PRINT#1,USING":##";A(I,1)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4070</b> GOSUB52500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4080</b> BEEP:GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4090</b> GOTO4490</pre>

"Ammunition refill failed": the text that is never shown

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4300</b> BEEP:PSET(16,156):PRINT#1,A$(I);"タ゛ンヤクホキュウ シッハ゜イ!";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4310</b> GOTO4070</pre>

The next one

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4490</b> NEXT</pre>

For the enemy, half the time, and it gets whatever is in value 0, which lines 1306, 1400 and 1420 may have changed

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4500</b> FORI=0TOFM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4510</b> IFB(I,4)&lt;1ORB(I,1)&lt;&gt;0THEN4990</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4520</b> IFRND(1)&gt;.5THENB(I,1)=B(I,0)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4990</b> NEXT</pre>

For each pinned squad: does it get up? You have 2,000 loops to answer

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5000</b> FORI=0TO11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5010</b> IFA(I,2)=0ORA(I,4)&lt;1THEN5490</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5020</b> PSET(16,140):PRINT#1,A$(I);"ノ クキ゛ツ゛ケシ゛ョウタイヲ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5030</b> PSET(16,148):PRINT#1,"[Y]=カイシ゛ョ ,[N]=ソノママ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5040</b> FOR J=1 TO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5050</b> I$=INKEY$:IFI$="n"ORI$="y"ORI$="N"ORI$="Y"THENJ=2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5060</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5070</b> IFI$="y"ORI$="Y"THEN5100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5080</b> GOTO5400</pre>

If it took cover by order, always; if because of losses, one in two

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5100</b> IFA(I,2)=2OR(A(I,2)=1ANDRND(1)&gt;.5)THEN5300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5110</b> PSET(16,164):PRINT#1,"カイシ゛ョ シッハ゜イ!";:GOTO5400</pre>

It gets up

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5300</b> PSET(16,164):PRINT#1,"カイシ゛ョ セイコウ !";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5310</b> A(I,2)=0:A(I,3)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5320</b> PSET(442,I&#42;8+96):PRINT#1,C$(0);" ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5400</b> BEEP:GOSUB52500:GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5490</b> NEXT</pre>

The enemy's, the same and without asking

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5500</b> FORI=0TOFM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5510</b> IFB(I,2)=0ORB(I,4)&lt;1THEN5990</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5600</b> IFB(I,2)=2OR(B(I,2)=1ANDRND(1)&gt;.5)THENB(I,2)=0:B(I,3)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5990</b> NEXT</pre>

The points of the next turn: two per living squad, for each side

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7000</b> MP=0:FORI=0TO11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7010</b> A(I,8)=0:A(I,3)=0:IFA(I,4)&lt;1THEN7090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7020</b> MP=MP+2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7090</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7100</b> TP=0:FORI=0TOFM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7110</b> B(I,8)=0:IFB(I,4)&lt;1THEN7190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7120</b> TP=TP+2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7190</b> NEXT</pre>

It ends if one side has nobody left, if the headquarters has been taken or if the commander has left

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7200</b> IFMP&lt;1ORTP&lt;1THEN8000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7300</b> IFMF&lt;&gt;0THEN8000</pre>

And also by time: 45 turns in real combat or 30 when cheating, plus two per level, plus a random 0 to 9 drawn again every turn

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7500</b> TU=TU+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7510</b> IFTU&gt;(3-FF)&#42;15+FL&#42;2+INT(RND(1)&#42;10)THEN8000</pre>

Another turn

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7550</b> GOSUB59000:GOSUB59100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7600</b> GOTO1000</pre>

On to END: leaves at 0xDD50 how it ended and the men left in each squad

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>8000</b> P=&amp;HDD50:POKEP,MF:POKEP+1,FM:POKEP+2,EN:POKEP+3,BN:POKEP+4,FF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>8010</b> FORI=0TO11:POKEP+5+I,A(I,4):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>8020</b> FORI=0TOFM:POKEP+17+I,B(I,4):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>8900</b> RUN "END"</pre>

Nobody gets here: RUN does not come back

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>8990</b> END</pre>

YOUR ACTION. Counts the squads that can still do something; if none, the points are gone

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10000</b> F1=0:FORI=0TO11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10020</b> IFA(I,8)&gt;2ORA(I,4)&lt;1ORA(I,2)&lt;&gt;0ORA(I,3)=0THEN10040</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10030</b> F1=F1+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10040</b> NEXT:IFF1=0THENMP=0:GOSUB59100:RETURN</pre>

Who? A to L; 0 passes one point and @ passes them all

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10050</b> PSET(16,140):PRINT#1,"ト゛ノフ゛タイヘ メイレイ? A-L";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10060</b> PSET(16,148):PRINT#1,"[@]=All Pass,[0]=Pass1";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10100</b> GF=1:GOSUB56000:GF=0:IFI$="0"THENMP=MP-1:GOSUB59100:GOTO14000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10105</b> IFI$="/"THENGOSUB58000:GOTO10100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10110</b> IFI$&gt;="a"ANDI$&lt;="l"THENI$=CHR$(ASC(I$)-32)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10120</b> IFI$&lt;"@"ORI$&gt;"L"THEN10100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10130</b> M=ASC(I$)-65:IFM=-1THENMP=0:GOSUB59100:GOTO14000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10140</b> IFA(M,8)&gt;1ORA(M,4)&lt;1ORA(M,2)&lt;&gt;0ORA(M,3)=0THENBEEP:GOTO10100</pre>

Shows it in the window

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10200</b> GOSUB51000:GOSUB56500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10205</b> GG=M:GOSUB60000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10210</b> PSET(16,140):PRINT#1,A$(M);" ヘノ メイレイ";</pre>

What it does depends on its order: 1 searches twice, 3 moves twice, 4 fires once for two points, and 2 does one of each, in the order you like

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10220</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10230</b> PSET(16,156):IFA(M,3)=2ANDA(M,8)=0THEN10300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10240</b> IFA(M,3)=1THENN=1:PRINT#1,"サクテキ!";:GOTO10500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10250</b> IFA(M,3)=3THENN=2:PRINT#1,"イト゛ウ!";:GOTO10500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10260</b> IFA(M,3)=4THENN=3:MP=MP-1:PRINT#1,"シャケ゛キ!";:GOTO10500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10270</b> IFA(M,3)=2ANDA(M,8)=1THENN=1:PRINT#1,"サクテキ!";:GOTO10500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10280</b> IFA(M,3)=2ANDA(M,8)=-1THENN=2:PRINT#1,"イト゛ウ!";:GOTO10500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10300</b> PRINT#1,"[1]サクテキ , [2]イト゛ウ?";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10310</b> GOSUB50000:IFI$&lt;"1"ORI$&gt;"2"THEN10310</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10320</b> N=VAL(I$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10330</b> IFN=2THENA(M,8)=1ELSEA(M,8)=-1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10340</b> GOTO10510</pre>

Notes the action and spends a point

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10500</b> GOSUB52800:A(M,8)=ABS(A(M,8))+1:IFN=3THENA(M,8)=2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10510</b> DU=M:GOSUB59200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10520</b> MP=MP-1:GOSUB59100</pre>

Does the order get through? With the commander dead, one in four fails. Alive but far (if the squares apart in X times those apart in Y exceed 100), nine in ten fail. The action is lost all the same

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10530</b> IFA(0,4)&lt;1ANDRND(1)&lt;.25THEN10590</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10540</b> IFA(0,4)&gt;0ANDABS(A(M,5)-A(0,5))&#42;ABS(A(M,6)-A(0,6))&gt;100ANDRND(1)&gt;.1THEN10590</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10550</b> GOTO10600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10590</b> PSET(16,172):PRINT#1,"メイレイ トウタツセス゛!";:BEEP:GOSUB52500:GOSUB51000:RETURN</pre>

Search, move or fire

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10600</b> FZ=-1:ON N GOSUB20000,25000,30000</pre>

If searching has found an enemy, those with orders to fire who are within eight squares with a clear line of fire may shoot at him

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10700</b> IFMP&gt;0ANDFZ&lt;&gt;-1THEN10800</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10710</b> GOTO14000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10800</b> F=0:FORI=0TO11:D(I)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10810</b> IFA(I,1)&lt;1ORA(I,8)&gt;1ORA(I,4)&lt;1ORA(I,2)&lt;&gt;0ORA(I,3)&lt;&gt;4THEN10890</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10820</b> IFABS(B(FZ,5)-A(I,5))&gt;8ORABS(B(FZ,6)-A(I,6))&gt;8THEN10890</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10830</b> LR=0:A1=A(I,5):A2=A(I,6):A3=B(FZ,5):A4=B(FZ,6):GOSUB50100:IFLR&lt;&gt;0THEN10890</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10850</b> D(I)=1:F=F+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10890</b> NEXT:IFF=0THEN14000</pre>

They are asked one by one. Each man adds 4 shots, and 10 with a machine gun

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11000</b> BEEP:GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11010</b> PSET(16,140):PRINT#1,USING"X=## Y=## ノテキニタイシ";B(FZ,5),B(FZ,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11020</b> PSET(16,148):PRINT#1,USING"ワカ゛ ## フ゛タイカ゛ コウケ゛キカノウ";F</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11100</b> BP=0:FORI=0TO11:IFD(I)=0THEN11190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11120</b> PSET(16,156):PRINT#1,A$(I);"コウケ゛キサンカ? [Y]or[N]";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11130</b> GOSUB50000:IFI$="n"ORI$="N"THEND(I)=0:GOTO11190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11140</b> IFI$&lt;&gt;"y"ANDI$&lt;&gt;"Y"THEN11130</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11150</b> MP=MP-1:GOSUB59100:IFMP&lt;1THENI=11:GOTO11190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11160</b> A(I,1)=A(I,1)-1:A(I,8)=2:DU=I:GOSUB59300:GOSUB59200:PSET(266,I&#42;8+96):PRINT#1,A$(I);:IFRND(1)&lt;ZZ THENA(I,9)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11170</b> BP=BP+A(I,4)&#42;4:IFI&gt;9THENBP=BP+A(I,4)&#42;6</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11190</b> NEXT</pre>

And they fire. But they fire at square FX,FY, which here is the block that was searched (1 to 12), not the enemy's square

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11200</b> IFBP=0THEN14000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11300</b> GOSUB40000</pre>

Redraws the window and returns

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14000</b> IFMP&lt;1THENGOSUB57000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14100</b> GOSUB51000:RETURN</pre>

THE ENEMY'S ACTION. A random squad among those that can act

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15000</b> J=0:FORI=0TOFM:E(I)=0:IFB(I,2)&lt;&gt;0ORB(I,8)&gt;1ORB(I,4)&lt;1THEN15090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15010</b> J=1:E(I)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15090</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15100</b> IFJ=0THENTP=0:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15110</b> M=INT(RND(1)&#42;(FM+1)):IFE(M)=0THEN15110</pre>

One point, and according to its order

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15200</b> B(M,8)=B(M,8)+1:TP=TP-1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15220</b> IFB(M,3)=1THEN15300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15230</b> IFB(M,3)=3THEN15600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15240</b> IFB(M,3)=4THEN16000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15250</b> RETURN</pre>

He searches a random three-by-three block at most two blocks away. He sees 80 per cent of whoever is there, and half of the pinned ones. He does not need a clear line of sight

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15300</b> SX=(B(M,5)+2)\3:SY=(B(M,6)+2)\3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15310</b> SX=INT(RND(1)&#42;5)-2+SX:SY=INT(RND(1)&#42;5)-2+SY</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15320</b> IFSX&lt;1ORSX&gt;12ORSY&lt;1ORSY&gt;12THENRETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15330</b> FORI=0TO11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15340</b> IFA(I,4)&lt;1OR(A(I,5)+2)\3&lt;&gt;SX OR(A(I,6)+2)\3&lt;&gt;SY THEN15390</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15350</b> IFA(I,2)&lt;&gt;0THEN IFRND(1)&lt;.5THENA(I,9)=1:GOTO15390ELSE15390</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15360</b> IFRND(1)&lt;.8THENA(I,9)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15390</b> NEXT:RETURN</pre>

It flees: straight up

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15600</b> IFB(M,0)=-1THENSY=-1:SX=0:GOTO15650</pre>

Towards one of your squads (-10 and below) or a companion, one step

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15605</b> SS=B(M,0):IFSS&lt;-1THENSS=INT((-1&#42;SS)/10)-1:IFSS&gt;=0ANDSS&lt;12THENSY=SGN(A(SS,6)-B(M,6)):SX=SGN(A(SS,5)-B(M,5)):GOTO15650ELSE15680</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15610</b> SS=B(M,0):SY=SGN(B(SS,6)-B(M,6)):SX=SGN(B(SS,5)-B(M,5))</pre>

If there is river or the edge, a random step, up to fifteen tries

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15650</b> I=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15660</b> IFVPEEK(&amp;HF000+(SY+B(M,6)-1)&#42;36+SX+B(M,5)-1)&lt;&gt;3ANDB(M,5)+SX&lt;37ANDB(M,5)+SX&gt;0ANDB(M,6)+SY&lt;37THEN15700</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15670</b> I=I+1:IFI&gt;15THENRETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15680</b> SX=INT(RND(1)&#42;3)-1:SY=INT(RND(1)&#42;3)-1:GOTO15660</pre>

He leaves by the top of the map: counted as withdrawn

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15700</b> IFB(M,6)+SY&lt;1THENEB=EB+1:EN=EN+B(M,4):GOTO15750</pre>

He moves and is no longer seen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15705</b> LX=B(M,5):LY=B(M,6):GOSUB58500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15710</b> B(M,5)=B(M,5)+SX:B(M,6)=B(M,6)+SY:B(M,9)=0</pre>

If he reaches his companion, he joins it. But if he was going for one of yours, SS is that squad's number and it is compared with the enemy squad of the same number: when that is his own, he joins himself and vanishes

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15720</b> IFB(M,5)=B(SS,5)ANDB(M,6)=B(SS,6)ANDB(SS,4)&gt;0THENB(SS,4)=B(SS,4)+B(M,4):GOTO15750ELSERETURN</pre>

Wiped

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15750</b> FORI=0TO9:B(M,I)=0:NEXT:RETURN</pre>

He fires at the last on the list among those he sees within eight squares with a clear line of fire: the machine guns come first

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16000</b> IFB(M,1)&lt;1THENB(M,8)=2:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16010</b> J=-1:FORI=0TO11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16020</b> IFA(I,4)&lt;1OR A(I,9)&lt;&gt;1THEN16090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16030</b> IFABS(A(I,5)-B(M,5))&gt;8ORABS(A(I,6)-B(M,6))&gt;8THEN16090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16035</b> LR=0:A1=B(M,5):A2=B(M,6):A3=A(I,5):A4=A(I,6):GOSUB50100:IFLR&lt;&gt;0THEN16090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16040</b> J=I</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16090</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16100</b> IFJ&lt;0THENRETURN</pre>

The message

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16150</b> GOSUB51000:PSET(16,148):PRINT#1,A$(J);"カ゛コウケ゛キヲ ウケテイマス!";</pre>

One load is spent here, but it is that of the squad being shot at

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16160</b> A(J,1)=A(J,1)-1</pre>

Four shots per man, twelve with a machine gun, half if the target is pinned. Each shot hits 16 times in 100, and there is a beep per shot. The ground gives no cover

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16200</b> EP=B(M,4)&#42;4:IFLEFT$(B$(M),1)="キ"THENEP=EP&#42;3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16210</b> IFA(J,2)&lt;&gt;0THENEP=EP/2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16220</b> DW=0:FORK=1TOEP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16225</b> BEEP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16230</b> IFRND(1)&gt;.84THENDW=DW+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16240</b> NEXT</pre>

The losses. A squad that takes some is pinned

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16250</b> PSET(16,172):IFDW=0THENPRINT#1,"ヒカ゛イ ナシ!";:GOSUB52500:GOSUB51000:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16260</b> IFDW&gt;=A(J,4)THENDW=A(J,4):PRINT#1,"セ゛ンメツ!";:GOSUB52500:I4=J:GOSUB51500:GOSUB51000:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16270</b> PRINT#1,DW;"メイ ヒカ゛イ!";:GOSUB52500:G1=DW:GG=J:GOSUB60100:GOSUB51000:RETURN</pre>

Nobody gets here

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18900</b> B(M,8)=2:RETURN</pre>

SEARCHING. The map goes by blocks of three by three squares, 12 by 12

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20000</b> GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20010</b> PSET(16,140):PRINT#1,USING"&amp;         &amp; ##ー##";A$(M),A(M,5),A(M,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20020</b> FX=(A(M,5)+2)\3:FY=(A(M,6)+2)\3:PSET(16,148):PRINT#1,USING"メカ゛スクェアNo ##ー##";FX,FY</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20030</b> PSET(16,156):PRINT#1,"カーソル・キー テ゛キイロイ カーソルヲ";:PSET(16,164):PRINT#1,"ウコ゛カシテ Ret Key";</pre>

A yellow frame moved with the cursor keys, at most two blocks away

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20100</b> PX=FX:PY=FY:NX=FX:NY=FY:GOTO20160</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20110</b> GOSUB50000:IFI$=CHR$(13)THEN20250</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20120</b> IFI$&lt;CHR$(28)ORI$&gt;CHR$(31)THEN20110</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20130</b> IFI$=CHR$(28)THENFX=FX+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20132</b> IFI$=CHR$(29)THENFX=FX-1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20134</b> IFI$=CHR$(30)THENFY=FY-1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20136</b> IFI$=CHR$(31)THENFY=FY+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20140</b> IFFX&gt;NX+2THENFX=NX+2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20142</b> IFFY&gt;NY+2THENFY=NY+2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20144</b> IFFX&lt;NX-2THENFX=NX-2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20146</b> IFFY&lt;NY-2THENFY=NY-2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20150</b> IFFX&lt;1THENFX=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20152</b> IFFY&lt;1THENFY=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20154</b> IFFX&gt;12THENFX=12</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20156</b> IFFY&gt;12THENFY=12</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20160</b> LINE(328+(PX-1)&#42;10,(PY-1)&#42;7)-(338+(PX-1)&#42;10,7+(PY-1)&#42;7),4,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20170</b> LINE(328+(HX-1)&#42;10,(HY-1)&#42;7)-(358+(HX-1)&#42;10,21+(HY-1)&#42;7),15,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20180</b> LINE(328+(FX-1)&#42;10,(FY-1)&#42;7)-(338+(FX-1)&#42;10,7+(FY-1)&#42;7),10,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20190</b> PX=FX:PY=FY:GOTO20110</pre>

RETURN: there

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20250</b> LINE(328+(FX-1)&#42;10,(FY-1)&#42;7)-(338+(FX-1)&#42;10,7+(FY-1)&#42;7),4,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20260</b> LINE(328+(HX-1)&#42;10,(HY-1)&#42;7)-(358+(HX-1)&#42;10,21+(HY-1)&#42;7),15,B</pre>

The enemies in that block

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20300</b> F2=0:FORI=0TOFM:E(I)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20310</b> IFB(I,4)&lt;1THEN20490</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20320</b> IF(B(I,5)+2)\3&lt;&gt;FX OR(B(I,6)+2)\3&lt;&gt;FY THEN20490</pre>

One already seen only needs a clear line

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20325</b> IFB(I,9)=1THEN20350</pre>

In woods, in a building or pinned, 40 per cent get away

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20330</b> GG=VPEEK(&amp;HF000+(B(I,6)-1)&#42;36+B(I,5)-1):IF(GG=2ORGG=5ORB(I,2)&lt;&gt;0)ANDRND(1)&gt;.6THEN20490</pre>

And another 17.5 per cent, always

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20335</b> IFRND(1)&lt;.175THEN20490</pre>

And another 20 if he is not advancing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20340</b> IFB(I,3)&lt;&gt;3ANDRND(1)&gt;.8THEN20490</pre>

And if something blocks the line of fire

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20350</b> LR=0:A1=A(M,5):A2=A(M,6):A3=B(I,5):A4=B(I,6):GOSUB50100:IFLR&lt;&gt;0THEN20490</pre>

Seen: his square is told and drawn. FZ keeps the last one

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20360</b> GG=I:GOSUB60400:F2=F2+1:FZ=I</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20370</b> PSET(16,164):PRINT#1,USING"##ー## ニテキフ゛タイ ! ";B(I,5),B(I,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20380</b> BEEP:GOSUB52500:PSET(16,164):PRINT#1,SPACE$(28);</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20490</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20500</b> IFF2=0THENPSET(16,164):PRINT#1,"テキ ハッケン テ゛キス゛   !";:GOSUB52500</pre>

Done

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20910</b> GOSUB51000:RETURN</pre>

MOVING, with the number keys as a compass

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25000</b> GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25010</b> PSET(16,140):PRINT#1,USING"&amp;         &amp; ##ー##";A$(M),A(M,5),A(M,6):XX=A(M,5):YY=A(M,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25020</b> PSET(16,148):PRINT#1,"ト゛コ ヘ イト゛ウ ?";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25030</b> PSET(24,156):PRINT#1,"7 8 9";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25040</b> PSET(24,164):PRINT#1,"4 + 6";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25050</b> PSET(24,172):PRINT#1,"1 2 3";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25060</b> SX=0:SY=0</pre>

The key, turned into steps in X and Y

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25100</b> GOSUB50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25110</b> IFI$&lt;"1"ORI$&gt;"9"ORI$="5"THEN25100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25120</b> J=VAL(I$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25130</b> IFJ MOD3=0THENSX=SX+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25140</b> IFJ MOD3=1THENSX=SX-1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25150</b> IFJ&gt;6THENSY=SY-1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25160</b> IFJ&lt;4THENSY=SY+1</pre>

You cannot leave the map... except by the bottom

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25200</b> IFA(M,5)+SX&gt;36THENBEEP:GOTO25060</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25210</b> IFA(M,6)+SY&gt;36THENBEEP:GOTO26000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25220</b> IFA(M,6)+SY&lt;1THENBEEP:GOTO25060</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25230</b> IFA(M,5)+SX&lt;1THENBEEP:GOTO25060</pre>

Nor enter the river

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25250</b> IFVPEEK(&amp;HF000+(SY+A(M,6)-1)&#42;36+SX+A(M,5)-1)=3THENBEEP:GOTO25060</pre>

It moves; on moving, the enemy loses sight of it

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25260</b> GG=M:GOSUB60150</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25300</b> A(M,5)=A(M,5)+SX:A(M,6)=A(M,6)+SY:A(M,9)=0:A(M,7)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25310</b> GOSUB57100:GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25320</b> IFMP&lt;1THENRETURN</pre>

Redrawn

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25400</b> PSET(16,140):PRINT#1,USING"&amp;         &amp; ##ー##";A$(M),A(M,5),A(M,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25410</b> PSET(16,148):PRINT#1,"ヘイト゛ウ シマス!";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25415</b> GG=M:GOSUB60000:DU=M:GOSUB59400</pre>

The enemy headquarters: victory. It says MT = 0 and not MP = 0, and the points left must still be spent

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25417</b> IFA(M,5)=MX ANDA(M,6)=MY THENBEEP:PSET(16,156):PRINT#1,"テキシレイフ゛ センキョ!";:GOSUB52500:GOSUB51000:MT=0:TP=0:MF=1:RETURN</pre>

In real combat, the mines

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25418</b> IFFF=0THENGOSUB60200:IFI1&lt;&gt;0THENRETURN</pre>

Assault the square? It costs another point

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25420</b> PSET(16,156):PRINT#1,"キンセツコウケ゛キ シマスカ?[Y]or[Other]";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25430</b> GOSUB50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25440</b> IFI$="Y"ORI$="y"THENGOSUB35000:MP=MP-1:GOSUB59100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25900</b> GOSUB51000:RETURN</pre>

Leaving by the bottom is withdrawing: those men are saved. If it is the commander, the game ends

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26000</b> PSET(16,180):PRINT#1,"センセンリタ゛ツ? [Y]or[N]";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26010</b> GOSUB50000:IFI$="n"ORI$="N"THENPSET(16,180):PRINT#1,SPACE$(23);:GOTO25060</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26020</b> IFI$="y"ORI$="Y"THEN26100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26030</b> GOTO26010</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26100</b> BB=BB+1:BN=BN+A(M,4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26110</b> I4=M:GOSUB51600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26120</b> IFM=0THENMF=2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26130</b> RETURN</pre>

FIRING. If the turn began with enemies in the same square, it is a point-blank fight with all of them

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30000</b> IFA(M,7)=0THEN30500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30010</b> J=0:EP=0:FORI=0TOFM:E(I)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30020</b> IFB(I,4)&lt;1ORB(I,5)&lt;&gt;A(M,5)ORB(I,6)&lt;&gt;A(M,6)THEN30080</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30030</b> E(I)=1:J=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30040</b> IFB(I,1)&lt;1THEN30080</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30050</b> IFLEFT$(B$(I),1)="キ"THENIFB(I,3)=4THENL=B(I,4)&#42;11:GOTO30070ELSEL=B(I,4):GOTO30070</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30060</b> IFB(I,3)=4THENL=B(I,4)&#42;4ELSEL=B(I,4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30070</b> IFB(I,2)&lt;&gt;0THENL=L/2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30075</b> EP=EP+L</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30080</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30090</b> IFJ=0THEN30500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30095</b> PSET(16,140):PRINT#1,USING"##ー##";A(M,5),A(M,6)</pre>

Your squads in that square with orders to fire may join in. BP is not set to zero first here either

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30100</b> FORI=0TO11:D(I)=0:IFI=M THEN30150</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30110</b> IFA(I,4)&lt;1ORA(I,5)&lt;&gt;A(M,5)ORA(I,6)&lt;&gt;A(M,6)THEN30180</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30120</b> IFA(I,1)&lt;1ORA(I,8)&gt;1ORA(I,3)&lt;&gt;4THEN30180</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30130</b> PSET(16,148):PRINT#1,A$(I);"ハ サンカ? [Y]or[N]?";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30135</b> GOSUB50000:IFI$="N"ORI$="n"THEN30175</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30140</b> IFI$="Y"ORI$="y"THEN30150</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30145</b> GOTO30135</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30150</b> D(I)=1:IFI&gt;9THENL=A(I,4)&#42;10ELSEL=A(I,4)&#42;4</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30160</b> IFA(I,2)&lt;&gt;0THENL=L/2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30170</b> BP=BP+L:IFRND(1)&lt;ZZ THENA(I,9)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30175</b> PSET(16,148):PRINT#1,SPACE$(22);</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30180</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30200</b> GOSUB45000:RETURN</pre>

At a distance. The commander may fire once; riflemen, twice; machine guns, three times; and no more than their loads

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30500</b> RO=1:IFM&gt;0THENRO=2:IFM&gt;9THENRO=3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30510</b> IFA(M,1)&lt;RO THENRO=A(M,1)</pre>

The list of enemies seen within eight squares, with a clear line of fire

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30600</b> J=0:FORI=0TOFM:E(I)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30610</b> IFB(I,4)&lt;1ORB(I,9)=0THEN30690</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30620</b> IFABS(B(I,5)-A(M,5))&gt;8ORABS(B(I,6)-A(M,6))&gt;8THEN30690</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30625</b> LR=0:A1=A(M,5):A2=A(M,6):A3=B(I,5):A4=B(I,6):GOSUB50100:IFLR&lt;&gt;0THEN30690</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30630</b> E(I)=1:J=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30690</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30700</b> GOSUB51000:PSET(16,140):PRINT#1,A$(M);:PRINT#1,USING" ##ー##";A(M,5),A(M,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30710</b> PSET(16,148):IFJ=0THENPRINT#1,"コウケ゛キカノウナ テキハ ハッケンテ゛キス゛!";:GOTO30800</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30720</b> PX=16:PY=148:FORI4=0TOFM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30730</b> IFE(I4)=0THEN30790</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30740</b> PSET(PX,PY):PRINT#1,USING"X=## Y=## :";B(I4,5),B(I4,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30750</b> PX=PX+88:IFPX&gt;190THENPX=16:PY=PY+8</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30760</b> IFPY&gt;165THENI4=FM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30790</b> NEXT</pre>

Fire?

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30800</b> PSET(16,172):PRINT#1,"シャケ゛キ? [Y]or[N]";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30810</b> GOSUB50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30820</b> IFI$="N"ORI$="n"THENGOSUB51000:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30830</b> IFI$&lt;&gt;"y"ANDI$&lt;&gt;"Y"THEN30810</pre>

How many times? With no loads left (0 or less) no number is accepted, and there is no way out

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30840</b> IFRO=1THEN RR=1:GOTO30900</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30850</b> PSET(16,172):PRINT#1,USING"ナンカイ コウケ゛キ? [1]-[#]";RO</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30860</b> GOSUB50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30870</b> IFI$&lt;"1"ORI$&gt;"3"THEN30860</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30880</b> RR=VAL(I$):IFRR&gt;RO THEN30860</pre>

The square, typed in, two digits for X and two for Y: you may fire blind

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30900</b> FORI4=1TORR:PSET(16,172):PRINT#1,SPACE$(28);</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30910</b> PSET(16,172):PRINT#1,"ト゛コ ヲ ?;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30920</b> PSET(48,180):PRINT#1,"X=";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30930</b> LA=72:LB=180:GOSUB53000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30940</b> FX=VAL(F$):IFFX&lt;1ORFX&gt;36ORABS(FX-A(M,5))&gt;8THENBEEP:GOTO30910</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30950</b> PSET(48,188):PRINT#1,"Y=";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30960</b> LA=72:LB=188:GOSUB53000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30970</b> FY=VAL(F$):IFFY&lt;1ORFY&gt;36ORABS(FY-A(M,6))&gt;8THENBEEP:GOTO30950</pre>

Whatever stops the shot on the way: a building or a tree

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30980</b> LR=0:A1=A(M,5):A2=A(M,6):A3=FX:A4=FY:GOSUB50100:IFLR=5THENLM$="タテモノニ アタッタ!":GOSUB60800:GOTO31900</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30990</b> IFLR=2THENLM$="トチュウ キ ニアタッタ!":GOSUB60800:GOTO31900</pre>

The first enemy in that square, seen or not

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31000</b> I6=-1:FORI5=0TOFM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31010</b> IFFX&lt;&gt;B(I5,5)ORFY&lt;&gt;B(I5,6)ORB(I5,4)&lt;1THEN31090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31020</b> I6=I5:I5=FM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31090</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31100</b> IFI6&lt;0THENLM$="テキ ハッケンテ゛キス゛   !":GOSUB60800:GOTO31900</pre>

Four shots per man, ten with a machine gun; half if the target is in woods or a building. 16 in 100 hit

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31200</b> DW=0:BP=A(M,4)&#42;4:IFM&gt;9THENBP=BP&#42;2.5</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31205</b> GG=VPEEK(&amp;HF000+(FY-1)&#42;36+FX-1):IFGG=2ORGG=5THENBP=BP/2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31210</b> FORI5=1TOBP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31220</b> IFRND(1)&gt;.84THENDW=DW+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31230</b> NEXT</pre>

The result. Losses do not pin the enemy

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31240</b> GG=I6:GOSUB60400:IFDW=0THENLM$="コウカ ナシ!":GOSUB60800:GOTO31900</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31250</b> IFDW&lt;B(I6,4)THENLM$="センカ アリ!":GOSUB60800::B(I6,4)=B(I6,4)-DW:GOTO31900</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31260</b> LM$="テキフ゛タイ カイメツ!":GOSUB60800:GG=I6:GOSUB60510</pre>

One time in five, the enemy sees where the shot came from. The loads are taken off

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31900</b> IFRND(1)&gt;.8THENA(M,9)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31910</b> NEXT:A(M,1)=A(M,1)-RR:DU=M:GOSUB59300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32000</b> GOSUB51000:RETURN</pre>

THE ASSAULT. Those who were in the starting square and have not acted may join. Three shots per man, two with a machine gun, and a load is spent even if there is none. BP is not set to zero first: it carries over from earlier fights

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35000</b> FORK=0TO11:D(K)=0:IFK=M THEN35070</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35010</b> IFA(K,4)&lt;1ORA(K,2)&lt;&gt;0THEN35090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35020</b> IFA(K,5)&lt;&gt;XX ORA(K,6)&lt;&gt;YY THEN35090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35030</b> IF(A(K,3)=3ANDA(K,8)&lt;2)OR(A(K,3)=2ANDA(K,8)&lt;1)THEN35040ELSE35090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35040</b> GOSUB51000:PSET(16,140):PRINT#1,A$(K);"モ コウケ゛キニ サンカ?"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35045</b> PSET(32,148):PRINT#1,"[Y]or[Other]?";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35050</b> GOSUB50000:IFI$&lt;&gt;"Y"ANDI$&lt;&gt;"y"THEN35085</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35060</b> GG=K:GOSUB60150:A(K,5)=A(M,5):A(K,6)=A(M,6):A(K,7)=0:MP=MP-2:GOSUB59100:DU=K:GOSUB59400:GG=K:GOSUB60000:IFRND(1)&gt;.8THENA(K,9)=1ELSEA(K,9)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35070</b> D(K)=1:A(K,8)=2:A(K,1)=A(K,1)-1:DU=K:GOSUB59200:GOSUB59300:IFRND(1)&lt;ZZ THENA(K,9)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35080</b> BP=BP+A(K,4)&#42;3:IFK&gt;9THENBP=BP-A(K,4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35085</b> GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35090</b> NEXT</pre>

The defenders: four shots per man; a machine gun, twelve if it had orders to fire and one if not; half if pinned. Without ammunition, none

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35100</b> EP=0:EE=0:FORK=0TOFM:E(K)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35110</b> IFB(K,4)&lt;1ORB(K,5)&lt;&gt;A(M,5)ORB(K,6)&lt;&gt;A(M,6)THEN35190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35120</b> E(K)=1:EE=1:IF B(K,1)&lt;1 THEN 35190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35130</b> B(K,1)=B(K,1)-1:L=B(K,4)&#42;4:IFLEFT$(B$(K),1)&lt;&gt;"キ"THEN35150</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35140</b> IFB(K,3)=4THENL=B(K,4)&#42;12ELSEL=B(K,4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35150</b> IFB(K,2)&lt;&gt;0THENL=L/2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35160</b> EP=EP+L</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35190</b> NEXT</pre>

There was nobody

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35200</b> IFEE=0THENPSET(16,200):PRINT#1,"テキ ソンサ゛イセス゛!";:GOSUB52500:BEEP:GOSUB51000:RETURN</pre>

To the fight

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36000</b> GOSUB45000:RETURN</pre>

The joint fire of line 11300: the enemies in FX,FY. As FX and FY are block and not square numbers, there is hardly ever one

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40000</b> L=0:FORK=0TOFM:E(K)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40010</b> IFB(K,5)&lt;&gt;FX ORB(K,6)&lt;&gt;FY ORB(K,4)&lt;1THEN40090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40020</b> E(K)=1:L=L+B(K,4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40090</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40095</b> GOSUB51000:PSET(16,140):PRINT#1,USING"X=## Y=## ヘノ コウケ゛キ゛";FX,FY</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40097</b> GG=VPEEK(&amp;HF000+(FY-1)&#42;36+FX-1):IFGG=2ORGG=5THENBP=BP/2</pre>

The dice are thrown and damage is announced, whether anybody is there or not

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40100</b> DW=0:FORK=1TOBP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40110</b> BEEP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40120</b> IFRND(1)&gt;.84THENDW=DW+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40130</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40140</b> IFDW=0THENPSET(16,156):PRINT#1,"コウカ ナシ!";:GOTO41000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40150</b> PSET(16,148):PRINT#1,"テキニ ヒカ゛イ!";</pre>

It is shared out among whoever is there

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40200</b> I5=0:IFDW&gt;=L THENDW=L</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40300</b> FORK=0TOFM:IFE(K)=0THEN40490</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40310</b> IFRND(1)&gt;.5THEN40490</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40320</b> B(K,4)=B(K,4)-1:IFB(K,4)&lt;1THENGG=K:GOSUB60500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40330</b> DW=DW-1:IFDW&lt;1THENK=FM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40490</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40500</b> IFDW&gt;0THEN40300</pre>

How many squads have fallen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40600</b> IFI5&gt;0THENPSET(16,156):PRINT#1,"テキ";I5;"フ゛タイ セ゛ンメツ";:TP=TP-I5&#42;2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>41000</b> GOSUB52500:GOSUB51000:RETURN</pre>

CLOSE COMBAT. One die per shot: one in five hits

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45000</b> GOSUB51000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45010</b> PSET(16,140):PRINT#1,USING"X=##  Y=## ノ タタカイ ";A(M,5),A(M,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45100</b> DW=0:FORK=1TOBP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45110</b> IFRND(1)&gt;.8THENDW=DW+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45120</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45130</b> DV=0:FORK=1TOEP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45140</b> IFRND(1)&gt;.8THENDV=DV+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45150</b> NEXT</pre>

There cannot be more losses than men. The result is told

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45200</b> DU=0:FORK=0TO11:IFD(K)=1THENDU=DU+A(K,4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45210</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45220</b> DT=0:FORK=0TOFM:IFE(K)=1THENDT=DT+B(K,4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45230</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45300</b> IFDW&gt;DT THENDW=DT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45310</b> IFDV&gt;DU THENDV=DU</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45320</b> PSET(16,156):PRINT#1,"ヒカ゛イ  ";:PRINT#1,USING"ミカタ=##  テキ=##";DV,DW</pre>

Yours are shared out, one at a time and at random. With zero losses the first round is still made, and one man may fall all the same

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45400</b> FORK=0TO11:IFD(K)=0THEN45490</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45410</b> IFRND(1)&gt;.5THENGG=K:G1=1:GOSUB60100ELSE45490</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45420</b> IFA(K,4)&lt;1THENPSET(16,164):PRINT#1,A$(K);"セ゛ンメツ!";:I4=K:GOSUB51500:D(K)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45430</b> DV=DV-1:IFDV&lt;1THENK=11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45490</b> NEXT:IFDV&gt;0THEN45400</pre>

The enemy's, the same way

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45500</b> I5=0:FORK=0TOFM:IFE(K)=0THEN45590</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45510</b> IFRND(1)&gt;.5THENB(K,4)=B(K,4)-1ELSE45590</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45520</b> IFB(K,4)&lt;1THENGG=K:GOSUB60500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45530</b> DW=DW-1:IFDW&lt;1THENK=FM</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45590</b> NEXT:IFDW&gt;0THEN45500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45600</b> IFI5&gt;0THENPSET(16,172):PRINT#1,"テキ";I5;"フ゛タイ セ゛ンメツ!";:GOSUB52500</pre>

Done

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>46000</b> GOSUB51000:RETURN</pre>

Waits for a key, using up random numbers, and beeps

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50000</b> I$=INKEY$:IFI$&lt;&gt;""THEN50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50010</b> I$=INKEY$:DU=RND(1):IFI$=""THEN50010</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50020</b> BEEP:RETURN</pre>

THE LINE OF FIRE from A1,A2 to A3,A4. With LD = 0 it is always clear. The angle, by arc tangent; on the same row it is set by hand, always to the right: if the target is to the left, it looks the wrong way

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50100</b> IFLD=0THENRETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50110</b> IFA2-A4=0THENZ1=3.14159/2:GOTO50200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50150</b> Z1=ATN((A1-A3)/(A2-A4))</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50200</b> IFA2-A4&gt;0THENZ1=Z1+3.14159</pre>

Square by square, without the first and the last

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50210</b> A8=A1:A9=A2:FORA5=1TOINT(SQR((A1-A3)^2+(A2-A4)^2))</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50220</b> A6=INT(SIN(Z1)&#42;A5)+A1:A7=A2+INT(COS(Z1)&#42;A5)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50230</b> IF(A6=A8 ANDA7=A9)OR(A6=A3 ANDA7=A4)THEN50390</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50240</b> A8=A6:A9=A7</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50250</b> A0=VPEEK(&amp;HF000+(A7-1)&#42;36+A6-1)</pre>

Fully: a building always blocks it, and woods one time in two

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50260</b> IFLD=2AND((A0=2ANDRND(1)&gt;.5)ORA0=5)THENA5=100:LR=A0</pre>

Half: a building one time in two, and woods one in four

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50270</b> IFLD=1AND((A0=2ANDRND(1)&gt;.75)OR(A0=5ANDRND(1)&gt;.5))THENA5=100:LR=A0</pre>

LR is left at 0 if clear; if not, with what blocks it

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50390</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50490</b> RETURN</pre>

Waits for a key while the squad's dot blinks on the small map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50500</b> AX=A(I,5):AY=A(I,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50510</b> AC=BC(VPEEK(&amp;HF000+(AY-1)&#42;36+AX-1))</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50520</b> AX=((AX-1)\3)&#42;10+((AX-1)MOD3)&#42;3+329</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50530</b> AY=((AY-1)\3)&#42;7+((AY-1)MOD3)&#42;2+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50600</b> I$=INKEY$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50610</b> LINE(AX,AY)-(AX+2,AY+1),CC(AC),BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50620</b> FORD1=1TO25:NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50630</b> LINE(AX,AY)-(AX+2,AY+1),15,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50640</b> IFI$=""THEN50600ELSEBEEP:RETURN</pre>

Wipes the message panel

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>51000</b> LINE(15,136)-(246,211),1,BF:RETURN</pre>

One of your squads destroyed: its two points are lost

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>51500</b> MP=MP-2:GOSUB59100</pre>

Wiped from the small map, the window and the list

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>51600</b> GG=I4:GOSUB60150</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>51800</b> FORI7=0TO9:A(I4,I7)=0:NEXT:PSET(250,I4&#42;8+96):PRINT#1,SPACE$(30)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>51900</b> RETURN</pre>

Wipes the list

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>52000</b> LINE(250,96)-(492,211),1,BF:RETURN</pre>

Two waits, long and short

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>52500</b> FORD9=1TO2300:NEXT:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>52800</b> FORD9=1TO600:NEXT:RETURN</pre>

Asks for a two-digit number

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>53000</b> F$="00"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>53100</b> PSET(LA,LB):PRINT#1,F$;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>53110</b> GOSUB50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>53120</b> IFI$=CHR$(13)THENRETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>53130</b> IFI$&lt;"0"ORI$&gt;"9"THEN53110</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>53140</b> F$=RIGHT$(F$+I$,2):GOTO53100</pre>

"Hit Any Key": never called

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>54000</b> PSET(24,188):PRINT#1,"Hit Any Key !";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>54010</b> GOSUB50000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>54020</b> PSET(24,188):PRINT#1,SPACE$(15);</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>54030</b> RETURN</pre>

The list: letter, name, square, men, loads and order

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55000</b> FORDU=0TO11</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55010</b> GOSUB55500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55090</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55200</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55500</b> IFA(DU,4)&lt;1THENRETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55510</b> PSET(250,DU&#42;8+96):PRINT#1,CHR$(65+DU);":";:PRINT#1,USING"&amp;       &amp; ##ー##: #";A$(DU),A(DU,5),A(DU,6),A(DU,4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55520</b> GOSUB 59300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55540</b> PSET(442,DU&#42;8+96):IFA(DU,2)=1ORA(DU,2)=2THENPRINT#1,"クキ゛ツ゛ケ";:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>55560</b> PRINT#1,C$(A(DU,3));:RETURN</pre>

Waits for a key. The cursor keys move the window three blocks and it goes on waiting

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56000</b> IFGF=1THENGOSUB50000ELSEGOSUB50500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56010</b> IFI$&lt;CHR$(28)ORI$&gt;CHR$(31)THENGOSUB56900:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56020</b> IFI$=CHR$(28)THENHX=HX+3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56030</b> IFI$=CHR$(29)THENHX=HX-3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56040</b> IFI$=CHR$(30)THENHY=HY-3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56050</b> IFI$=CHR$(31)THENHY=HY+3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56100</b> GOSUB59900:GOSUB56900</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56220</b> GOTO56000</pre>

The window, onto a squad

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56500</b> HX=(A(M,5)-1)\3:HY=(A(M,6)-1) \ 3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56510</b> GOSUB59900:RETURN</pre>

Empties the keyboard

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56900</b> IFINKEY$&lt;&gt;""THEN56900</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>56910</b> RETURN</pre>

THE WINDOW of 9 x 9 squares: frame, coordinates, ground (with the machine code), your squads and the enemies seen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57000</b> IFHX=IX ANDHY=IY THEN57110ELSELINE(328+(IX-1)&#42;10,(IY-1)&#42;7)-(358+(IX-1)&#42;10,21+(IY-1)&#42;7),4,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57010</b> LINE(328+(HX-1)&#42;10,(HY-1)&#42;7)-(358+(HX-1)&#42;10,21+(HY-1)&#42;7),15,B</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57020</b> PSET(218,47):PRINT#1,USING"X= ##ー##";(HX-1)&#42;3+1,(HX-1)&#42;3+9</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57030</b> PSET(218,57):PRINT#1,USING"Y= ##ー##";(HY-1)&#42;3+1,(HY-1)&#42;3+9</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57100</b> POKE&amp;HDD6F,(HY-1)&#42;3+1:POKE&amp;HDD6E,(HX-1)&#42;3+1:DEF USR=&amp;HDD50:DU=USR(0)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57110</b> FORJ1=0TO11:IFA(J1,4)&lt;1THEN57140</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57130</b> GG=J1:GOSUB60000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57140</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57150</b> FORJ1=0TOFM:IFB(J1,4)&lt;1ORB(J1,9)&lt;&gt;1THEN57190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57160</b> IFB(J1,5)&lt;KX ORB(J1,5)&gt;KX+8ORB(J1,6)&lt;KY ORB(J1,6)&gt;KY+8THEN57190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57170</b> PSET((B(J1,5)-(HX-1)&#42;3-1)&#42;16+48,(B(J1,6)-(HY-1)&#42;3-1)&#42;12+27),0:PRINT #1,"&#42;"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57190</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>57200</b> RETURN</pre>

THE HELP (/ key): the white dots of your squads on the small map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58000</b> PSET(216,32):PRINT#1,"Help Mode !"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58010</b> FORLO=0TO11:IFA(LO,4)&lt;1THEN58050</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58020</b> LX=A(LO,5):LY=A(LO,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58030</b> LC=7:GOSUB58600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58050</b> NEXT:IFEF=1THENRETURN</pre>

When cheating, those of all the enemies too, in blue

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58060</b> IFFF=0THEN58160</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58100</b> FORLO=0TOFM:IFB(LO,4)&lt;1THEN58150</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58110</b> LX=B(LO,5):LY=B(LO,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58120</b> LC=1:GOSUB58600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58150</b> NEXT</pre>

The letters A to L make that squad blink; RETURN leaves

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58160</b> PSET(216,32):PRINT#1,"Hit Ret Key!"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58165</b> OO=-1:FOROI=11TO0STEP-1:IFA(OI,4)&gt;0THENOO=OI</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58166</b> NEXT:IFOO=-1THENRETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58170</b> J$=INKEY$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58180</b> IFJ$=CHR$(13)THEN58290</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58190</b> IFJ$&gt;"@"ANDJ$&lt;"M"THENIFA(ASC(J$)-65,4)&gt;0THENOO=ASC(J$)-65</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58200</b> IFJ$&gt;CHR$(96)ANDJ$&lt;"m"THENIFA(ASC(J$)-97,4)&gt;0THENOO=ASC(J$)-97</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58205</b> PSET(250,OO&#42;8+96):PRINT#1," "</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58210</b> OX=A(OO,5):OY=A(OO,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58220</b> OC=VPEEK(&amp;HF000+(OY-1)&#42;36+OX-1):IFOC=1THENOC=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58230</b> OX=((OX-1)\3)&#42;10+((OX-1)MOD3)&#42;3+329</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58240</b> OY=((OY-1)\3)&#42;7+((OY-1)MOD3)&#42;2+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58250</b> LINE(OX,OY)-(OX+2,OY+1),CC(OC),BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58255</b> FOROI=0TO15:NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58257</b> PSET(250,OO&#42;8+96):PRINT#1,CHR$(OO+65);</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58260</b> LINE(OX,OY)-(OX+2,OY+1),15,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58270</b> GOTO58170</pre>

The enemies not yet seen are taken off

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58290</b> PSET(216,32):PRINT#1,SPACE$(12);:IFFF=0THEN58360</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58300</b> FORLO=0TOFM:IFB(LO,4)&lt;1ORB(LO,9)=1THEN58350</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58310</b> LX=B(LO,5):LY=B(LO,6)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58320</b> GOSUB58500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58350</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58360</b> GOSUB59000:RETURN</pre>

A dot (three by two) on the small map, in the colour of the ground or of LC

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58500</b> LC=BC(VPEEK(&amp;HF000+(LY-1)&#42;36+LX-1))</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58600</b> LX=((LX-1)\3)&#42;10+((LX-1)MOD3)&#42;3+329</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58610</b> LY=((LY-1)\3)&#42;7+((LY-1)MOD3)&#42;2+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58620</b> LINE(LX,LY)-(LX+2,LY+1),CC(LC),BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>58690</b> RETURN</pre>

The turn and the points

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59000</b> PSET(216,32):PRINT#1,SPACE$(12);</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59010</b> PSET(216,32):PRINT#1,USING" Turn ###";TU</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59020</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59100</b> PSET(216,72):PRINT#1,SPACE$(12);</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59110</b> PSET(216,72):PRINT#1,USING"Point ### ";MP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59120</b> RETURN</pre>

The list: wipes the letter of a squad that has finished, and writes its loads or square

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59200</b> IFA(DU,8)&lt;2THENRETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59210</b> PSET(250,DU&#42;8+96):PRINT#1," ":RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59220</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59300</b> PSET(418,DU&#42;8+96)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59310</b> PRINT#1,USING":##";A(DU,1):RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59400</b> PSET(346,DU&#42;8+96):PRINT#1,USING"##ー##";A(DU,5),A(DU,6):RETURN</pre>

Moves the window without leaving the map

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59900</b> IFHX&lt;1THENHX=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59910</b> IFHY&lt;1THENHY=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59920</b> IFHX&gt;10THENHX=10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59930</b> IFHY&gt;10THENHY=10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59935</b> KX=(HX-1)&#42;3+1:KY=(HY-1)&#42;3+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59940</b> GOSUB57000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59950</b> IX=HX:IY=HY</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>59960</b> RETURN</pre>

The letter of one of your squads, on the small map and in the window

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60000</b> G$=CHR$(65+GG)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60010</b> LX=A(GG,5):LY=A(GG,6):LC=7:GOSUB58600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60050</b> IFA(GG,5)&lt;KX ORA(GG,5)&gt;KX+8ORA(GG,6)&lt;KY ORA(GG,6)&gt;KY+8THEN60090</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60060</b> PSET((A(GG,5)-(HX-1)&#42;3-1)&#42;16+56,(A(GG,6)-(HY-1)&#42;3-1)&#42;12+31),0:PRINT#1,G$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60090</b> RETURN</pre>

Losses in one of your squads: it is pinned and loses its order

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60100</b> A(GG,4)=A(GG,4)-G1:PSET(402,GG&#42;8+96):PRINT#1,USING"#";A(GG,4):A(GG,2)=1:A(GG,3)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60110</b> PSET(442,GG&#42;8+96):PRINT#1,"クキ゛ツ゛ケ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60140</b> RETURN</pre>

Takes a squad off its square

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60150</b> LX=A(GG,5):LY=A(GG,6):GOSUB58500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60180</b> G$=" ":GOTO60050</pre>

The mines: one to three men. They are not used up: the same one goes off again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60200</b> I1=0:FORI0=0TO12:IFA(M,5)=F(I0,0)ANDA(M,6)=F(I0,1)THENI1=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60210</b> NEXT:IFI1=0THENRETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60220</b> PSET(16,172):PRINT#1,"シ゛ライタ゛!";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60230</b> G1=INT(RND(1)&#42;3+1):IFG1&gt;=A(M,4)THENPRINT#1," セ゛ンメツ!";:I4=M:GOSUB51500:GOSUB52500:GOSUB51000:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60240</b> PRINT#1,G1;"メイ ヒカ゛イ!";:GG=M:GOSUB60100:GOSUB52500:GOSUB51000:RETURN</pre>

An enemy in sight

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60400</b> B(GG,9)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60410</b> LX=B(GG,5):LY=B(GG,6):LC=1:GOSUB58600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60490</b> RETURN</pre>

An enemy squad destroyed

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60500</b> E(GG)=0:I5=I5+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60510</b> LX=B(GG,5):LY=B(GG,6):GOSUB58500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60520</b> FORG1=0TO9:B(GG,G1)=0:NEXT:TP=TP-2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60590</b> RETURN</pre>

The message after a shot

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60800</b> GOSUB60850:PSET(16,172):PRINT#1,LM$;:GOSUB52500:GOSUB60850:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60850</b> LINE(16,172)-(246,211),1,BF:RETURN</pre>

Wipes the letter in the list

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60900</b> PSET(250,DU&#42;8+96):PRINT#1," ":RETURN</pre>

An error: to the title. CTRL+STOP: nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61000</b> RUN "autoexec.bas"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61100</b> RETURN</pre>

## END


An error: to the title; CTRL+STOP, nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10</b> CLEAR 600,&amp;HDD2E:DEFINT A-T</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11</b> ON STOP GOSUB 61100:STOP ON:ON ERROR GOTO 61000</pre>

What MAIN left at 0xDD50: how it ended, the enemy squads, the men withdrawn on each side, the mode, and those left in each squad

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20</b> P=&amp;HDD50:MF=PEEK(P):FM=PEEK(P+1):EN=PEEK(P+2):BN=PEEK(P+3):FF=PEEK(P+4)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30</b> DIM A(11),B(FM)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40</b> FORI=0TO11:A(I)=PEEK(P+5+I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50</b> FORI=0TOFM:B(I)=PEEK(P+17+I):NEXT</pre>

Text screen; the score at zero

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> SCREEN 0:ON ERROR GOTO 61000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> WIDTH 40</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>120</b> SC=0</pre>

Taking the headquarters is worth 1,000 points; the commander leaving, 1,000 less

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>130</b> LOCATE 5,2:IF MF=2 THEN SC=SC-1000:PRINT "キカン ハ ニンム トチュウ テ゛ トウホ゛ウ !"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>140</b> IF MF=1 THEN SC=SC+1000:PRINT "キカン ハ ミコ゛ト ニ ニンム タッセイ  !"</pre>

Survivors, dead and withdrawn on each side. Each of your dead takes 20 points and each enemy gives them. You had 56

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>150</b> A=0:FOR I=0 TO 11:A=A+A(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>160</b> B=0:FOR I=0 TO FM:B=B+B(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>170</b> LOCATE 10,5:PRINT "セイソ゛ンシャ   シホ゛ウシャ    センセンリタ゛ツ";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>180</b> LOCATE 0,7:PRINT "ワカ゛ク゛ン :";:LOCATE 0,9:PRINT "テキ ク゛ン :";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>190</b> LOCATE 10,7:PRINT A;"ニン";:LOCATE 10,9:PRINT B;"ニン";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>200</b> LOCATE 21,7:PRINT 56-A-BN;"ニン";:LOCATE 21,9:PRINT FM&#42;5+1-B-EN;"ニン";:SC=SC-(56-A-BN)&#42;20+(FM&#42;5+1-B-EN)&#42;20</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>210</b> LOCATE 31,7:PRINT BN;"ニン";:LOCATE 31,9:PRINT EN;"ニン";</pre>

The verdict: over 1,200, over 700, over 200, over -200, or less; with one sentence for real combat and another for cheat mode

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>220</b> LOCATE 2,13:IF SC&gt;1200 AND FF=0 THEN PRINT "テンサイ テキ ナ シキ ノウリョク タ゛ !";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>230</b> IF SC&gt;1200 AND FF=1 THEN PRINT "ユウシュウ ナ シキ ノウリョク タ゛ カ゛";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>240</b> IF SC&gt;700 AND FF=0 THEN PRINT "ヒシ゛ョウニ ユウシュウ ナ シキ ノウリョク タ゛ !";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>250</b> IF SC&gt;700 AND FF=1 THEN PRINT "シキ ノウリョク ハ マア マア タ゛カ゛";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>260</b> IF SC&gt;200 AND FF=0 THEN PRINT "ヨリ イッソウ ノ ト゛リョク ヲ モトム !";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>270</b> IF SC&gt;200 AND FF=1 THEN PRINT "ト゛リョク カ゛ タリナイ !";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>280</b> IF SC&gt;-200 AND FF=0 THEN PRINT "Low レヘ゛ル テ゛ レンシュウ シテ !";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>290</b> IF SC&gt;-200 AND FF=1 THEN PRINT "センホ゜ウ ヲ カエテミタラ ?";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>300</b> IF FF=0 THEN PRINT "シ゛ッセン レヘ゛ル ハ 10ネン ハヤイ!";:GOTO 320</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>310</b> PRINT "ナニ ヲ カンカ゛エテイルノタ゛ ?";</pre>

And one more for over 700 when cheating

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>320</b> LOCATE 5,15:IF FF=1 AND SC&gt;700 THEN PRINT "ショセン カンニンク゛ テ゛ノ ショウリ タ゛ヨ !";</pre>

A key, and back to the title

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>330</b> LOCATE 10,21:PRINT "Hit Any Key     !";</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>340</b> I$=INKEY$:IF I$&lt;&gt;"" THEN 340</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>350</b> I$=INKEY$:IF I$="" THEN 350</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>360</b> RUN "AUTOEXEC.BAS"</pre>

Nobody gets here

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>370</b> END</pre>

An error: to the title. CTRL+STOP: nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61000</b> RUN "AUTOEXEC.BAS"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61010</b> END</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>61100</b> RETURN</pre>

## SAMPLE


A test program left on the disk: no other calls it. Loads the machine code, the banner, map 2 and the ground tiles

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5</b> CLEAR 500,&amp;HDD30</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>6</b> BLOAD "put.BIN"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10</b> SCREEN 7</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11</b> LINE (0,0)-(511,211),1,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12</b> COPY "logo.dat" TO (16,2),0,PSET</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13</b> COPY "map2.map" TO (328,0),0,PSET</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15</b> COPY "font.dat" TO (0,0),1,PSET</pre>

The same set-up as in INI

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20</b> DEF USR=&amp;HDD50</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40</b> BLOAD "map2.dat",S</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>50</b> POKE &amp;HDD6C,27</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60</b> POKE &amp;HDD6A,48</pre>

The screen panels, in blue

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> LINE (15,136)-(272,211),4,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> LINE (300,96)-(492,211),4,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>120</b> LINE (214,30)-(310,41),4,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>130</b> LINE (214,46)-(310,65),4,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>140</b> LINE (214,70)-(310,81),4,BF</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>150</b> LINE (328,84)-(449,84),4</pre>

Draws the window and stays there for ever

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>930</b> I=USR(8)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>999</b> GOTO 999</pre>
