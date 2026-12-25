# Under the hood

## Rebuilding the disk

The disk is not distributed. With yours in the root as `cityfight.dsk` (368,640 bytes, sha1 `eeffcfcec852eb9b3de4fba9d921a8d17bb731ae`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the disk put together byte for byte and the checks
    make test         # the tests (the ones on the game need gcc and the ROMs of a Japanese MSX2)
    make web          # the pages, with Jekyll

The listings, the names and the comments are in Spanish.

## The figures of the machine code

| | |
|---|---|
| bytes | 287 |
| of which, code | 253 |
| and data, named | 34 |
| unidentified bytes | 0 |
| instructions | 140 |
| commented instructions | 73 (52.1%) |
| routines and labels | 12 |

It does only one thing: paint the map window (`pinta_ventana`, 0xDD50), with 81 copies, one per square. Everything else is BASIC.

## The checks

- **10,890 screens** from 13 games, painted from the disk and compared with the game running: 0 pixels of difference.
- The 10,272 squares of the eight maps, just as they come out in the window: 0 different.
- The games run 1,041 of the 1,114 lines.

The loading times are approximate: the disk drive is not emulated in detail.

## The files

| File | What it is |
|---|---|
| AUTOEXEC.BAS, INI, MAIN, END | the game |
| PUT.BIN | the machine code |
| TITLE-1, TITLE-2 | the two title screens |
| LOGO.DAT | the lettering |
| FONT.DAT | the five kinds of ground |
| MAP1.DAT to MAP8.DAT | the maps: 36 rows of 36 numbers, from 1 to 5 |
| MAP1.MAP to MAP8.MAP | their small plans, already drawn |
| MAPTITLE | the names and where each headquarters is |
| DATA | what one program hands to another. **It is not a saved game** |
| SAMPLE, TITLE.PIC, PUT0.BIN, MAP 1.MAP | leftovers |

There are four dumps of the disk. The game is the same in all of them.
