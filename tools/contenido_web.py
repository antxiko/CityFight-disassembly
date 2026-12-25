#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'City Fight'
EDITOR = 'Pony / TSR'
ANIO = 1986
REPOSITORIO = 'https://github.com/antxiko/CityFight-disassembly'
SHA1 = 'eeffcfcec852eb9b3de4fba9d921a8d17bb731ae'
TAM = 287
CODIGO = 253
DATOS = 34
RUTINAS = 12
INSTRUCCIONES = 140
COMENTARIOS = 73


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>City Fight</em> es un juego de Pony y TSR de 1986, con la marca Ponyca, para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>City Fight</em> is a 1986 Pony and TSR (Ponyca) game for the MSX. All rights in the game remain with their holders. '
       'This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'City Fight - desensamblado comentado',
        'claim': 'Un juego de guerra por turnos: doce pelotones contra un cuartel. Aqu&iacute; est&aacute;n <b>los ocho mapas '
                 'enteros</b>, las reglas con sus n&uacute;meros y los ocho mapas ganados. Y sus secretos: <b>el fuego conjunto '
                 'cae siempre en la casilla que no es</b>, un comandante que <b>vale m&aacute;s muerto que lejos</b>, y una '
                 'pregunta sin respuesta que cuelga la partida.',
        'ficha': ['Pony y TSR - <b>(c) 1986</b>',
                  'programa de <b>Yasunori Tanioka</b>',
                  '<b>disquete</b>, en BASIC',
                  '<b>MSX2</b>',
                  'Volcado <b>eeffcfce...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos del disquete</b> o de '
                 '<b>ejecutarlo</b> en un emulador nuestro. Donde hemos tocado algo para ense&ntilde;arlo, est&aacute; dicho.'},
 'en': {'titulo': 'City Fight - commented disassembly',
        'claim': 'A turn-based war game: twelve squads against a headquarters. Here are <b>the eight maps whole</b>, the rules '
                 'with their numbers and all eight maps won. And its secrets: <b>joint fire always lands on the wrong '
                 'square</b>, a commander who <b>is worth more dead than far away</b>, and a question without an answer that '
                 'hangs the game.',
        'ficha': ['Pony and TSR - <b>(c) 1986</b>',
                  'program by <b>Yasunori Tanioka</b>',
                  '<b>disk</b>, in BASIC',
                  '<b>MSX2</b>',
                  'Dump <b>eeffcfce...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the disk's own "
                 'data</b> or from <b>running it</b> on an emulator of ours. Where we changed something to show it, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is, how to start and what a turn is like',
   'qu&eacute; es, c&oacute;mo se empieza y c&oacute;mo es un turno'),
  ('THE-RULES.html',
   'LAS-REGLAS.html',
   'The rules',
   'Las reglas',
   'the shots, the ground, the radio, the mines and the mark',
   'los tiros, el terreno, la radio, las minas y la nota'),
  ('THE-MAPS.html',
   'LOS-MAPAS.html',
   'The maps',
   'Los mapas',
   'all eight, drawn whole, with the headquarters',
   'los ocho, dibujados enteros, con el cuartel'),
  ('THE-ENEMY.html',
   'EL-ENEMIGO.html',
   'The enemy',
   'El enemigo',
   'how it thinks, and how to beat it at level 9',
   'c&oacute;mo piensa, y c&oacute;mo se le gana en el nivel 9'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the title, the screens, the editor and the endings',
   'la portada, las pantallas, el editor y los finales'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'only beeps', 'solo pitidos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'all 168, in Japanese and translated',
   'los 168, en japon&eacute;s y traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the fourteen finds, and what was left on the disk',
   'los catorce hallazgos, y lo que qued&oacute; en el disquete')],
 [('THE-PROGRAM.html',
   'EL-PROGRAMA.html',
   'The program',
   'El programa',
   'the 1,114 lines of BASIC, explained piece by piece',
   'las 1.114 l&iacute;neas de BASIC, explicadas por trozos'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the disk, the figures and the files',
   'rehacer el disquete, las cifras y los ficheros')]]

VIEJAS = {}

LOGOTIPO = 'titulo_2.png'
