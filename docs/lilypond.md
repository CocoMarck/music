# Lilypond

#### Documentación
- [Oficial Manuales EN Default](https://lilypond.org/manuals.html)
- [Oficial Manuales ES](https://lilypond.org/manuals.es.html)

#### Acceso directo
- [Modificadores de acorde más usuales](https://lilypond.org/doc/v2.23/Documentation/notation/common-chord-modifiers.es.html)
- [Escritura de notas](https://lilypond.org/doc/v2.24/Documentation/notation/writing-pitches.es.html). Subir o bajar octavas.
- [Notación básica de percusión](https://lilypond.org/doc/v2.25/Documentation/notation/basic-percussion-notation)
- [Notas de percusión](https://lilypond.org/doc/v2.25/Documentation/notation/percussion-notes)
- [Staff notation](https://lilypond.org/doc/v2.23/Documentation/snippets/staff-notation)
- [Notas de percusión](https://lilypond.org/doc/v2.25/Documentation/notation/percussion-notes)
- [Ligaduras de unión](https://lilypond.org/doc/v2.25/Documentation/notation/ties.es.html)

## Comandos
#### Compilar:
```bash
lilypond -o ./build -l WARNING lilypond/menu-song.ly
```

#### Reproducir midi con `timidity`
```bash
timidity -OO music.midi
```

#### Midi a audio con `timidity`
```bash
timidity -Ow -o music.ogg music.midi
```

#### Instrumentos midi disponibles
```bash
rg -n '^\s*\("' /usr/share/lilypond/2.24.4/scm/lily/midi.scm
```