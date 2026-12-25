# City Fight - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **City Fight** (Pony / TSR, 1986) for the MSX, a disk with 1,114 lines of BASIC and 287 bytes of machine code.

- **100 %** of the binary explained: 253 bytes of code and 34 of named data; not one byte unassigned.
- **52.1 %** of the instructions commented, 12 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The eight maps, whole: [THE MAPS](docs/THE-MAPS.md). The rules with their numbers, shot by shot: [THE RULES](docs/THE-RULES.md).
- The fire that always lands in the wrong place, and thirteen other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md). The 1,114 lines, explained: [THE PROGRAM](docs/THE-PROGRAM.md).
- Every picture and sound comes from reading the disk or running it on an MSX2 emulated by us.

The site: <https://antxiko.github.io/CityFight-disassembly/>
(in Spanish: <https://antxiko.github.io/CityFight-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `cityfight.dsk` (sha1 `eeffcfce...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
