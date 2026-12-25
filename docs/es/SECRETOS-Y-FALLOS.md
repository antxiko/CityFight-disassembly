# Secretos y fallos

Entre paréntesis, la línea del programa MAIN, que es el de la partida. Los hemos comprobado ejecutando; en varios, cambiando la memoria para llegar antes. Dos están solo leídos, y se dice.

## 1. El fuego conjunto no da nunca donde debe

![el ataque va a otro sitio](../imagenes/gif_buscar.gif)

Al encontrar a un enemigo, los demás pueden dispararle a la vez. Pero el programa tira a la casilla **del número del recuadro** que buscaste, y no a la suya (11300 y 40010). El enemigo está en 12,7 y el ataque cae en 4,3. Pone «¡bajas en el enemigo!» y no muere nadie.

## 2. Los golpes al aire se acumulan

![se suman](../imagenes/pantalla_asalto_se_suman.png)

En el cuerpo a cuerpo, los tiros **no se ponen a cero** entre un asalto y otro (35000). Asaltando casillas vacías se van sumando: 15, 30, 45… En doce asaltos, 180 tiros. El siguiente, ya de verdad, no lo aguanta nadie.

## 3. La pregunta sin respuesta

Si a un pelotón **sin munición** le dices que sí dispare, pregunta «¿cuántas veces? De 1 a 0». **Ningún número vale**, y no se puede salir: hay que apagar (30850).

## 4. Munición por debajo de cero

Cuando el enemigo te dispara, la munición **se la quita a tu pelotón**, no al suyo (16160). Y solo se repone si está justo a cero (4015): con menos uno, ya no vuelve.

## 5. El aviso que no sale nunca

«¡No ha llegado la munición!» El programa solo lo diría si hubiera menos de cuatro cargas donde siempre hay cero.

## 6. La línea de tiro, del revés

Si el blanco está en tu misma fila **y a la izquierda**, el juego mira los obstáculos de la derecha (50110). Se dispara a través de los edificios.

## 7. Enemigos que se esfuman

Un pelotón enemigo débil que busca compañero puede compararse **consigo mismo**. Cree que ha llegado junto a otro, y se borra (15720). En nuestras partidas no ha pasado: lo hemos provocado.

## 8. Bajas de regalo

En el cuerpo a cuerpo, a veces cae uno aunque el recuento diga que no ha muerto nadie (45400).

## 9. Suma donde debía restar

El que busca compañero suma las filas en vez de restarlas, y casi siempre le parece demasiado lejos (1340). *Solo leído.*

## 10. Ganas, y a seguir

Al tomar el cuartel, la partida no se corta: hay que gastar o pasar los puntos que queden (25417).

## 11. El cuartel imposible

El editor deja poner el cuartel en la columna 0, y ahí **no se puede entrar**. *Que lo deja, probado; que no se pueda ganar, leído.*

## 12. El disquete nuevo no vale

Cuando el editor se llena, pide un disquete recién formateado. Al ponerlo, busca en él un fichero que no está, y **el programa se para**.

## 13. Una errata

コウゲギ donde debía decir コウゲキ, «ataque».

## 14. Mejor muerto que lejos

Si el comandante está lejos, falla el 91 % de las órdenes. Si está **muerto**, solo el 24 %. *Medido con 120 órdenes de cada.*

# Lo que quedó en el disquete

![otro programa](../imagenes/resto_title_pic.png)

- **La pantalla de carga de otro programa**, cortada: se lee «R.A.D.X.-8» y «LOADING...». Es de 1988 y no la pide nadie. Los colores no son los suyos, que no están.
- **SAMPLE** no es un sonido: es un programa de prueba que pinta el mapa 2.
- Un mapa repetido, y un fichero que empieza como el programa y sigue con mapas.
- **Las fechas son del año 2000.** *Suposición nuestra:* el reloj del ordenador iba catorce años adelantado.
