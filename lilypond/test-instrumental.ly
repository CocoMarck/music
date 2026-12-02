\version "2.24.4"

% Generado por AI: opencode / modelo big-pickle.
% Prompt resumido: instrumental sencilla de prueba a 120 BPM con
% guitarra, flauta y bateria.

\header {
  title = "Test Instrumental"
  composer = "Generado con Big Pickle (opencode)"
}

% 8 compases, 4/4, 120 BPM. Progresion: C - Am - F - G (x2).

flauta = \absolute {
  \clef treble
  \key c \major
  \time 4/4
  \tempo 4 = 120
  \set Staff.midiInstrument = #"flute"

  c''4 e''4 g''2
  a''4 g''4 e''2
  f''4 a''4 c'''2
  d'''4 b''4 g''2
  c'''4 b''4 a''4 g''4
  e''4 f''4 g''4 a''4
  a''4 g''4 f''4 e''4
  d''2 c''2
}

guitarra = \absolute {
  \clef "treble_8"
  \key c \major
  \time 4/4
  \set Staff.midiInstrument = #"acoustic guitar (nylon)"

  c'8 e'8 g'8 e'8 g'8 e'8 c'8 e'8
  a8 c'8 e'8 c'8 e'8 c'8 a8 c'8
  f8 a8 c'8 a8 c'8 a8 f8 a8
  g8 b8 d'8 b8 d'8 b8 g8 b8

  c'8 e'8 g'8 e'8 g'8 e'8 c'8 e'8
  a8 c'8 e'8 c'8 e'8 c'8 a8 c'8
  f8 a8 c'8 a8 c'8 a8 f8 a8
  g8 b8 d'8 b8 d'8 b8 g8 b8
}

bateria = \drummode {
  \time 4/4
  \repeat unfold 8 {
    <bd hh>8 hh8 <sn hh>8 hh8 <bd hh>8 hh8 <sn hh>8 hh8
  }
}

\score {
  <<
    \new Staff {
      \set Staff.instrumentName = "Flauta"
      \flauta
    }
    \new Staff {
      \set Staff.instrumentName = "Guitarra"
      \guitarra
    }
    \new DrumStaff {
      \set DrumStaff.instrumentName = "Bateria"
      \bateria
    }
  >>
  \layout {}
  \midi {}
}
