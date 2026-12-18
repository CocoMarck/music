\version "2.24.0"

% Prompt resumido: "Version alternativa de Reloj de Vidrio con drum and bass estilo trap, y despues un drop."
% Generado por opencode (modelo: big-pickle).

\header {
  title = "Reloj de Vidrio (Trap/DnB Drop)"
  subtitle = "Version alternativa - hibrido drum and bass / trap"
  composer = "Generado por opencode (big-pickle)"
  tagline = "Creado con asistencia de IA (opencode/big-pickle) a partir de un prompt del usuario."
}

global = {
  \key e \minor
  \time 4/4
  \tempo "Half-time trap / DnB feel" 4 = 150
}

% Motivo derivado de Reloj de Vidrio, adaptado a 4/4.
leadMusic = \relative c'' {
  \global
  % Intro (bars 1-4)
  r1 | r2 r8 e8\p( g fis) | e4.( dis8) e8( fis g4) | b8( a g fis) e4 r4 |
  % Build (bars 5-8)
  e8\mf( fis g b) a4( g8 fis) | e8( g b a) g4( fis) | dis8( e fis g) a8( b c dis) | e8-> r8 e8-> r8 e16( dis e fis g a b c) |
  % Drop (bars 9-16)
  b8->\f( a g fis) e4.( d8) | c8( d e g) b4( a) | g8( fis e dis) e4.( b8) | c8( b a g) fis4( b) |
  e8( g b) r8 a8( g fis) r8 | g8( a b c) dis4( b) | e8( b g e) fis8( g a b) | e,1\fermata |
}

bassMusic = \relative c, {
  \global
  \clef bass
  % Intro (bars 1-4)
  e1\p | e1 | e2 b2 | e2 r2 |
  % Build (bars 5-8)
  e4.\mf e8 g4 b,4 | c4. c8 d4 b4 | a4. a8 b4 b4 | e8-> r8 e8-> r8 e4 b4 |
  % Drop (bars 9-16)
  e8\f e8 r8 e8 g4 b4 | c8 c8 r8 c8 d4 b4 | e8 e8 r8 b8 c4 g4 | a8 a8 r8 a8 b4 b4 |
  e8 e8 r8 e8 d8 d8 r8 d8 | c8 c8 r8 c8 b4 b4 | e8 g8 b8 e,8 b4 dis4 | e1\fermata |
}

drumMusic = \drummode {
  \global
  % Intro (bars 1-4)
  R1 | r2 r4 hh8\p hh8 | bd4 hh8 hh8 sn4 hh8 hh8 | bd4 hh8 hh8 sn4 hh4 |
  % Build (bars 5-8)
  bd8\mf hh8 hh8 hh8 sn8 hh8 hh8 hh8 | bd8 hh8 hh8 bd8 sn8 hh8 hh8 hh8 | bd16 bd16 hh8 hh8 hh8 sn16 sn16 sn8 hh8 hh8 | bd8-> sn8 bd8-> sn8 sn16 sn16 sn16 sn16 tommh16 tommh16 tomml16 tomml16 |
  % Drop (bars 9-16)
  bd8\f hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 hh8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 bd8 sn8 hh8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 bd8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 bd16 bd16 sn8 hh8 |
  bd8 hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 hh8 | bd8 bd8 sn8 hh16 hh16 bd8 hh8 sn16 sn16 tommh8 | bd8 hh8 sn8 hh8 bd16 bd16 sn8 tommh8 tomml8 | bd1\fermata |
}

\score {
  <<
    \new Staff \with {
      instrumentName = "Lead Synth"
      midiInstrument = "lead 2 (sawtooth)"
      \clef treble
    } { \leadMusic }
    \new Staff \with {
      instrumentName = "808 Bass"
      midiInstrument = "synth bass 1"
    } { \bassMusic }
    \new DrumStaff \with {
      instrumentName = "Drums"
    } { \drumMusic }
  >>
  \layout { }
  \midi { }
}
