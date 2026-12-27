\version "2.24.4"

% Título: Brisa Estelar (Versión Vals Acústico)
% Estilo: Vals pastoral en Sol Mayor, 3/4, 92 BPM
% Instrumentación: Flauta (melodía), Guitarra acústica (arpegios de vals), Cello (contrapunto) y Percusión suave (shaker/brush).

\header {
  title = "Brisa Estelar"
  subtitle = "Versión Vals Acústico"
  composer = "opencode"
}

flauta = \absolute {
  \clef treble
  \key g \major
  \time 3/4
  \tempo 4 = 92
  \set Staff.midiInstrument = #"flute"

  % Compases 1-4: Tema A (G - Em - C - D)
  d''4 g''4 b''4
  a''2.
  e''4 a''4 c'''4
  b''2.

  % Compases 5-8:
  c'''4 b''4 a''4
  g''4 fis''4 e''4
  d''4 e''4 fis''4
  g''2.

  % Compases 9-12: Tema B (Am - Bm - C - D)
  c'''4 a''4 e''4
  d'''4 b''4 g''4
  a''4 b''4 c'''4
  d'''2.

  % Compases 13-16: Cierre
  d'''4 b''4 g''4
  e''4 g''4 b''4
  a''4 fis''4 d''4
  g''2.
}

cello = \absolute {
  \clef bass
  \key g \major
  \time 3/4
  \set Staff.midiInstrument = #"cello"

  g,2.
  e,2.
  c,2.
  d,2.

  c,2.
  e,2.
  a,2.
  g,2.

  a,2.
  b,2.
  c,2.
  d,2.

  g,2.
  c,2.
  d,2.
  g,2.
}

guitarra = \absolute {
  \clef "treble_8"
  \key g \major
  \time 3/4
  \set Staff.midiInstrument = #"acoustic guitar (nylon)"

  g8 b8 d'8 b8 d'8 b8
  e8 g8 b8 g8 b8 g8
  c8 e8 g8 e8 g8 e8
  d8 fis8 a8 fis8 a8 fis8

  c8 e8 g8 e8 g8 e8
  e8 g8 b8 g8 b8 g8
  a8 c'8 e'8 c'8 e'8 c'8
  g8 b8 d'8 b8 d'8 b8

  a8 c'8 e'8 c'8 e'8 c'8
  b8 d'8 g'8 d'8 g'8 d'8
  c8 e8 g8 e8 g8 e8
  d8 fis8 a8 fis8 a8 fis8

  g8 b8 d'8 b8 d'8 b8
  c8 e8 g8 e8 g8 e8
  d8 fis8 a8 fis8 a8 fis8
  g2.
}

bateria = \drummode {
  \time 3/4
  \repeat unfold 16 {
    cymc8 hh8 hh8 hh8 hh8 hh8
  }
}

\score {
  <<
    \new Staff {
      \set Staff.instrumentName = "Flauta"
      \flauta
    }
    \new Staff {
      \set Staff.instrumentName = "Cello"
      \cello
    }
    \new Staff {
      \set Staff.instrumentName = "Guitarra"
      \guitarra
    }
    \new DrumStaff {
      \set DrumStaff.instrumentName = "Percusión"
      \bateria
    }
  >>
  \layout {}
  \midi {}
}
