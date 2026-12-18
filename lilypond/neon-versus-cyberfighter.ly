\version "2.24.0"

% Prompt resumido: "Instrumental nueva para fighter game en escenario cibernetico (idea: Pulso Neon Versus), con drop."
% Generado por opencode (modelo: big-pickle).

\header {
  title = "Neon Versus"
  subtitle = "Instrumental de pelea - escenario cibernetico"
  composer = "Generado por opencode (big-pickle)"
  tagline = "Creado con asistencia de IA (opencode/big-pickle) a partir de un prompt del usuario."
}

global = {
  \key a \minor
  \time 4/4
  \tempo "Aggressive cyber" 4 = 160
}

% Motivo central en Mi frigio (centro E, b2 = F natural): E F G B A G F E
leadMusic = \relative c'' {
  \global
  % Intro - sirena/arpegio (1-4)
  r1 | r1 | e16\mf( f g b e b g f) e16( f g b e b g f) | e16( f g b e b g f) e8-> r8 e8-> r8 |
  % Riff de tension (5-12)
  e8\f f16 g r8 b8 a16 g f8 e4 | e8 f16 g r8 b8 c16 b a8 g4 | e8 f16 g r8 b8 a16 g f8 e8 f16 g | a8 g16 f e8 d16 e r8 e8-> e4 |
  e8 f16 g r8 b8 a16 g f8 e4 | e8 f16 g r8 b8 c16 b a8 g4 | b8 a16 g f8 e16 f g8 f16 e d8 e16 d | e8-> r8 b'8-> r8 e,4-> r4 |
  % Riser (13-16)
  e16\mf( f g a) e16( f g a) e16( f g a) b16( a g f) | e16( f g a b c d e) d16( c b a g f e d) | e16( f g a b c d e) f16( e d c b a g f) | e8-> e8-> e8-> e8-> e16 e16 e16 e16 e8-> r8 |
  % Drop (17-24)
  e8->\ff f16 g r8 b8-> a8 g16 f e4 | r8 e16 f g8 b8-> c8 b16 a g8 e8 | e8-> f16 g r8 b8-> a8 g16 f e8 f16 g | a8-> g16 f e8-> d8 e4-> r4 |
  e8-> f16 g r8 b8-> a8 g16 f e4 | r8 g16 a b8 c8-> b8 a16 g f8 e8 | b'8-> a16 g f8 e16 f g8 f16 e d8 b8 | e8-> r8 e8-> r8 e2 |
  % Break (25-28)
  r1 | r2 e8\mf( g b a) | g8( f e d) e2 | r1 |
  % Drop final (29-34)
  e8->\ff f16 g r8 b8-> a8 g16 f e4 | r8 e16 f g8 b8-> c8 b16 a g8 e8 | e8-> f16 g r8 b8-> a8 g16 f e8 f16 g | a8-> g16 f e8-> d8 e4-> b'8-> r8 |
  e,8-> f16 g r8 b8-> c8 b16 a g8 f16 e | e8-> b'8-> e,4-> e2\fermata |
}

padMusic = \relative c' {
  \global
  % Intro (1-4)
  <e g b>1\p | <e f a c>1 | <e g b>1 | <e f a c>2 <e g b>4-> r4 |
  % Riff de tension (5-12)
  <e g b>4\f r8 <e g b>8 <d f a>4 r4 | <c e g>4 r8 <c e g>8 <d f a>4 r4 | <e g b>4 r8 <e g b>8 <d f a>4 <c e g>4 | <d f a>4 <c e g>4 <b e gis>4-> r4 |
  <e g b>4 r8 <e g b>8 <d f a>4 r4 | <c e g>4 r8 <c e g>8 <d f a>4 r4 | <g b d>4 <f a c>4 <d f a>4 <b d f>4 | <e gis b>8-> r8 <e gis b>8-> r8 <e gis b>4-> r4 |
  % Riser (13-16)
  <e g b>2\mf <d f a>2 | <c e a>2 <d f b>2 | <e g c>2 <f a d>2 | <e gis b>8-> <e gis b>8-> <e gis b>8-> <e gis b>8-> <e gis b>4-> r4 |
  % Drop (17-24)
  <e g b>8->\ff r8 <e g b>8 r8 <d f a>8 r8 <d f a>8 r8 | <c e g>8 r8 <c e g>8 r8 <d f a>8 r8 <d f a>8 r8 | <e g b>8-> r8 <e g b>8 r8 <d f a>8 r8 <c e g>8 r8 | <d f a>8 r8 <c e g>8 r8 <b e gis>4-> r4 |
  <e g b>8-> r8 <e g b>8 r8 <d f a>8 r8 <d f a>8 r8 | <c e g>8 r8 <c e g>8 r8 <d f a>8 r8 <d f a>8 r8 | <g b d>8 r8 <f a c>8 r8 <d f a>8 r8 <b d f>8 r8 | <e gis b>8-> r8 <e gis b>8-> r8 <e gis b>2 |
  % Break (25-28)
  <e g b>1\p | <c e g>1 | <d f a>1 | <e gis b>1 |
  % Drop final (29-34)
  <e g b>8->\ff r8 <e g b>8 r8 <d f a>8 r8 <d f a>8 r8 | <c e g>8 r8 <c e g>8 r8 <d f a>8 r8 <d f a>8 r8 | <e g b>8-> r8 <e g b>8 r8 <d f a>8 r8 <c e g>8 r8 | <d f a>8 r8 <c e g>8 r8 <b e gis>4-> <b e gis>8-> r8 |
  <a c e>8 r8 <a c e>8 r8 <d f a>8 r8 <d f a>8 r8 | <e gis b>8-> <e gis b>8-> <e gis b>4-> <e gis b>2\fermata |
}

bassMusic = \relative c, {
  \global
  \clef bass
  % Intro (1-4)
  e1\p | a,1 | e1 | a,2 e4-> r4 |
  % Riff de tension (5-12)
  e8\f e8 r8 e8 d4 r8 d8 | c8 c8 r8 c8 d4 r8 d8 | e8 e8 r8 e8 d4 c4 | d4 c4 e4-> r4 |
  e8 e8 r8 e8 d4 r8 d8 | c8 c8 r8 c8 d4 r8 d8 | g4 f4 d4 b4 | e8-> r8 b8-> r8 e4-> r4 |
  % Riser (13-16)
  e4\mf e4 d4 d4 | c4 c4 b4 b4 | a4 a4 f4 f4 | e8-> e8-> e8-> e8-> e4-> r4 |
  % Drop (17-24)
  e8\ff e8 r8 e8 d8 d8 r8 d8 | c8 c8 r8 c8 d8 d8 r8 d8 | e8 e8 r8 e8 d8 d8 c8 c8 | d8 d8 c8 c8 e4-> r4 |
  e8 e8 r8 e8 d8 d8 r8 d8 | c8 c8 r8 c8 d8 d8 r8 d8 | g8 g8 f8 f8 d8 d8 b8 b8 | e8-> r8 b8-> r8 e2 |
  % Break (25-28)
  e1\p | c1 | d1 | e1 |
  % Drop final (29-34)
  e8\ff e8 r8 e8 d8 d8 r8 d8 | c8 c8 r8 c8 d8 d8 r8 d8 | e8 e8 r8 e8 d8 d8 c8 c8 | d8 d8 c8 c8 e4-> e8-> r8 |
  a,8 a8 r8 a8 d8 d8 r8 d8 | e8-> b8-> e4-> e2\fermata |
}

drumMusic = \drummode {
  \global
  % Intro (1-4)
  R1 | r2 r4 hh8\p hh8 | bd4 hh8 hh8 sn4 hh8 hh8 | bd4 hh8 hh8 sn4 <bd sn>4-> |
  % Riff de tension (5-12)
  bd8\f hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 hh8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 bd8 sn8 hh8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 bd8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 sn16 sn16 tommh8 tomml8 |
  bd8 hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 hh8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 bd8 sn8 hh8 | bd8 hh8 sn8 hh16 hh16 bd8 hh8 sn16 sn16 hh8 | bd8-> sn8 bd8-> sn8 <bd sn>4-> r4 |
  % Riser (13-16)
  bd16\mf hh16 hh16 hh16 sn16 hh16 hh16 hh16 bd16 hh16 hh16 hh16 sn16 hh16 hh16 hh16 | bd16 hh16 sn16 hh16 bd16 hh16 sn16 hh16 bd16 hh16 sn16 hh16 bd16 hh16 sn16 hh16 | sn16 hh16 sn16 hh16 sn16 hh16 sn16 hh16 sn16 sn16 sn16 sn16 sn16 sn16 sn16 sn16 | <bd sn>8-> <bd sn>8-> <bd sn>8-> <bd sn>8-> sn16 sn16 tommh16 tomml16 <bd cymc>8-> r8 |
  % Drop (17-24)
  <bd cymc>8\ff hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 hh8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 bd8 sn8 hh8 | <bd cymc>8 hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 bd8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 sn16 sn16 <bd sn>4-> |
  <bd cymc>8 hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 hh8 | bd8 bd8 sn8 hh16 hh16 bd8 hh8 sn16 sn16 tommh8 | bd8 hh8 sn8 hh8 bd16 bd16 sn8 tommh8 tomml8 | <bd cymc>8-> sn8 bd8-> sn8 <bd cymc>2 |
  % Break (25-28)
  bd4\p r4 sn4 r4 | bd4 r4 sn4 hh8 hh8 | bd4 r4 sn4 r4 | bd4 hh4 sn4 r4 |
  % Drop final (29-34)
  <bd cymc>8\ff hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 hh8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 bd8 sn8 hh8 | <bd cymc>8 hh16 hh16 sn8 hh16 hh16 bd8 hh16 hh16 sn8 bd8 | bd8 hh16 hh16 sn8 hh16 hh16 bd8 sn16 sn16 <bd sn>8-> r8 |
  <bd cymc>8 hh16 hh16 sn8 hh16 hh16 bd8 bd8 sn16 sn16 tommh8 | <bd cymc>8-> <bd sn>8-> <bd cymc>4-> <bd cymc>2\fermata |
}

\score {
  <<
    \new Staff \with {
      instrumentName = "Lead Synth"
      midiInstrument = "lead 1 (square)"
    } { \clef treble \leadMusic }
    \new Staff \with {
      instrumentName = "Cyber Pad"
      midiInstrument = "pad 2 (warm)"
    } { \clef treble \padMusic }
    \new Staff \with {
      instrumentName = "Bass"
      midiInstrument = "synth bass 1"
    } { \bassMusic }
    \new DrumStaff \with {
      instrumentName = "Drums"
    } { \drumMusic }
  >>
  \layout { }
  \midi { }
}
