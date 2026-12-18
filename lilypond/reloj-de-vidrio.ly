\version "2.24.0"

% Prompt resumido: "Generame una pieza musical nunca antes escuchada en este workdir."
% Generado por opencode (modelo: big-pickle).

\header {
  title = "Reloj de Vidrio"
  subtitle = "Miniatura asimétrica para flauta, piano y violonchelo"
  composer = "Generado por opencode (big-pickle)"
  tagline = "Creado con asistencia de IA (opencode/big-pickle) a partir de un prompt del usuario."
}

global = {
  \key e \minor
  \time 5/8
  \tempo "Con moto, como un mecanismo" 4 = 100
}

fluteMusic = \relative c'' {
  \global
  % Intro
  r8 e8\p( g fis e) | dis8( e fis4.) | r8 b,8( d cis b) | ais8( b cis4.) |
  % A
  e8\f( fis g) b8( a) | g8( fis e) dis4 | e8( g b) a8( g) | fis8( e dis) e4 |
  c'8( b a) g8( fis) | b8( a g) fis8( e) | dis8( e fis) g8( a) | b4.~ b4 |
  % B
  g8\mf( a b) d8( c) | b8( a g) fis4 | e8( fis g) a8( b) | c8( b a) g4 |
  fis8( g a) b8( c) | dis8( c b) a4 | g8( fis e) dis8( e) | e4.~\> e4\! |
  % Outro
  r8 b8\p( e dis e) | fis8( g fis4.) | r8 g8( fis e dis) | e2~ e8\fermata |
}

pianoRight = \relative c' {
  \global
  % Intro
  <e g b>8\p r8 <e g b>8 r8 <e g b>8 | <dis fis b>8 r8 <dis fis b>4. | <d fis b>8 r8 <d fis b>8 r8 <d fis b>8 | <cis fis ais>8 r8 <cis fis ais>4. |
  % A
  <e g b>8\mf r8 <e g b>8 <d fis a>8 r8 | <c e g>8 r8 <b dis fis>4. | <e g b>8 r8 <g b d>8 <fis a c>8 r8 | <dis fis b>8 r8 <e g b>4. |
  <a c e>8 r8 <a c e>8 <g b d>8 r8 | <g b e>8 r8 <g b e>8 <fis a d>8 r8 | <dis fis b>8 r8 <dis fis b>8 <e g c>8 r8 | <fis a b>4.~ <fis a b>4 |
  % B
  <g b d>8\f r8 <g b d>8 <f a c>8 r8 | <e g b>8 r8 <d fis a>4. | <c e g>8 r8 <c e g>8 <d fis a>8 r8 | <e g c>8 r8 <e g b>4. |
  <fis a c>8 r8 <fis a c>8 <g b d>8 r8 | <a c dis>8 r8 <fis b dis>4. | <g b e>8 r8 <e g b>8 <dis fis a>8 r8 | <e g b>4.~ <e g b>4 |
  % Outro
  <e g b>8\p r8 <e g b>8 r8 <e g b>8 | <dis fis b>8 r8 <dis fis b>4. | <b e g>8 r8 <b dis fis>8 r8 <b dis fis>8 | <b e g>2~ <b e g>8\fermata |
}

pianoLeft = \relative c {
  \global
  \clef bass
  % Intro
  e,8 r8 b'8 r8 e8 | b8 r8 fis4. | d8 r8 b'8 r8 d8 | fis,8 r8 cis4. |
  % A
  e8 r8 b'8 d,8 r8 | c8 r8 b4. | e8 r8 g8 d8 r8 | b8 r8 e4. |
  a,8 r8 e'8 g,8 r8 | e'8 r8 c8 d8 r8 | b8 r8 b8 a8 r8 | b4.~ b4 |
  % B
  g8 r8 d'8 f,8 r8 | e8 r8 d4. | c8 r8 g'8 d8 r8 | c8 r8 e4. |
  a,8 r8 e'8 b8 r8 | fis'8 r8 b,4. | e8 r8 b8 b8 r8 | e,4.~ e4 |
  % Outro
  e8 r8 b'8 r8 e8 | b8 r8 fis4. | e8 r8 b'8 r8 b,8 | e2~ e8\fermata |
}

celloMusic = \relative c {
  \global
  \clef bass
  % Intro
  e2~\p e8 | b2~ b8 | d2~ d8 | fis2~ fis8 |
  % A
  e4.\mf d4 | c4. b4 | e4. d4 | b4. e4 |
  a,4. g4 | e'4. d4 | b4. a4 | b2~ b8 |
  % B
  g4.\f f4 | e4. d4 | c4. d4 | c4. e4 |
  a4. b4 | fis4. b4 | e,4. b4 | e2~ e8 |
  % Outro
  e2~\p e8 | b2~ b8 | e,4. b'4 | e,2~ e8\fermata |
}

\score {
  <<
    \new Staff \with {
      instrumentName = "Flauta"
      midiInstrument = "flute"
    } { \fluteMusic }
    \new PianoStaff \with {
      instrumentName = "Piano"
    } <<
      \new Staff = "rh" \with { midiInstrument = "acoustic grand" } { \pianoRight }
      \new Staff = "lh" \with { midiInstrument = "acoustic grand" } { \pianoLeft }
    >>
    \new Staff \with {
      instrumentName = "Violonchelo"
      midiInstrument = "cello"
    } { \celloMusic }
  >>
  \layout { }
  \midi { }
}
