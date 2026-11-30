# Lilypond
- [Modificadores de acorde más usuales](https://lilypond.org/doc/v2.23/Documentation/notation/common-chord-modifiers.es.html)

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