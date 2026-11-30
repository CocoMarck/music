# Lilypond
- [Modificadores de acorde más usuales](https://lilypond.org/doc/v2.23/Documentation/notation/common-chord-modifiers.es.html)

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