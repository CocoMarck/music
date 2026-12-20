\version "2.24.4"
% AI remix (opencode/big-pickle). Prompt resumido: "remix de escalado-evolutivo.ly, doble duración, más elementos, cambios libres".

% Melodías
melodia_a = \fixed c'' {
  c4 r8 d2~ d8 | c1 | c4 r8 a,2~ a,8 | f1 | }

melodia_b = \fixed c'' {
  c8 r8 d8 r8 d8 r8 f4 | c1 | c8 r8 d8 r8 a,8 r8 c4 | f1 | }

melodia_c = \fixed c'' {
  c8 d8 e8 f8 e8 d8 c4 | a,8 c8 d8 e8 d4 c4 |
  c8 d8 e8 g8 f8 e8 d4 | c2. r4 | }

% C variada (clímax): secuencia ascendente, cierra en tónica
melodia_cx = \fixed c'' {
  c8 d8 e8 f8 g8 f8 e4 | a8 g8 e8 d8 c4 d4 |
  c8 d8 e8 g8 a8 g8 e4 | c2. r4 | }

% Contramelodía (entra en S6)
contra = \fixed c' {
  e2 g2 | a2 g2 | f2 g2 | e2. r4 | }

% Bajo (raíces C mayor I-vi-IV-V-I)
bajo_a = \fixed c {
  c4 r8 c8~ c2 | c4 r8 c8~ c2 | a,4 r8 a,8~ a,2 | f,4 r8 f,8~ f,2 | }

bajo_b = \fixed c {
  c8 r8 c8 r8 g,8 r8 g,8 r8 | c2 r2 |
  a,8 r8 a,8 r8 f,8 r8 f,8 r8 | f,2 r2 | }

bajo_c = \fixed c {
  c8 r8 r8 c8 r8 c8 r8 r8 | a,8 r8 r8 a,8 r8 a,8 r8 r8 |
  f,8 r8 r8 f,8 r8 g,8 r8 g,8 | c2. r4 | }

bajo_break = \fixed c {
  c1 | a,1 | f,2 g,2 | c1 | }

% Pad (acordes largos, refuerza armonía)
pad_a = \fixed c' {
  <c e g>1 | <c e g>1 | <a, c e>1 | <f a c'>1 | }
pad_b = \fixed c' {
  <c e g>1 | <a, c e>1 | <f a c'>1 | <g b d'>1 | }
pad_out = \fixed c' {
  <c e g>1 | <a, c e>1 | <f a c'>1 | <c e g>1 | }

% Batería
drum_a = \drummode { bd8 r8 sn8 bd8 r8 bd8 sn8 r8 | }
drum_b = \drummode { bd8 hh8 sn8 bd8 hh8 bd8 sn8 hh8 | }
drum_c = \drummode {
  bd8 hh8 sn8 hh8 bd8 hh8 sn8 hh8 | bd8 hh8 sn8 hh8 hh8 bd8 sn8 hh8 | }
drum_break = \drummode { bd4 r4 sn4 r4 | bd4 r4 sn8 bd8 r4 | bd4 r4 sn4 r4 | bd2 r2 | }
drum_hat = \drummode { hh8 hh8 hh8 hh8 hh8 hh8 hh8 hh8 | }

\header {
  title = "Escalado evolutivo (AI Remix)"
  composer = "Jean Abraham Chacón Candanosa / opencode (big-pickle)"
  tagline = "Generado con asistencia de IA (opencode/big-pickle)"
}

\score {
  <<
    \new Staff {
      \tempo 4 = 120 \time 4/4 \clef treble
      \set Staff.midiInstrument = "lead 1 (square)"
      \set Staff.instrumentName = "Lead"
      % S1 intro (8)
      \repeat unfold 8 { r1 }
      % S2 A (8)
      \repeat unfold 2 { \melodia_a }
      % S3 A' (8)
      \repeat unfold 2 { \melodia_b }
      % S4 B (8)
      \repeat unfold 2 { \melodia_c }
      % S5 break (8)
      \repeat unfold 2 { \melodia_a }
      % S6 B' variada (8)
      \repeat unfold 2 { \melodia_cx }
      % S7 A'' (8)
      \repeat unfold 2 { \melodia_b }
      % S8 outro (8)
      \repeat unfold 2 { \melodia_a }
    }
    \new Staff {
      \clef treble
      \set Staff.midiInstrument = "string ensemble 1"
      \set Staff.instrumentName = "Pad"
      % S1
      \repeat unfold 2 { \pad_a }
      % S2
      \repeat unfold 2 { \pad_a }
      % S3
      \repeat unfold 2 { \pad_a }
      % S4
      \repeat unfold 2 { \pad_b }
      % S5
      \repeat unfold 2 { \pad_a }
      % S6
      \repeat unfold 2 { \pad_b }
      % S7
      \repeat unfold 2 { \pad_a }
      % S8
      \repeat unfold 2 { \pad_out }
    }
    \new Staff {
      \clef treble
      \set Staff.midiInstrument = "flute"
      \set Staff.instrumentName = "Contra"
      % S1-S5 tacet (40)
      \repeat unfold 40 { r1 }
      % S6 contramelodía (8)
      \repeat unfold 2 { \contra }
      % S7-S8 tacet (16)
      \repeat unfold 16 { r1 }
    }
    \new Staff {
      \clef bass
      \set Staff.midiInstrument = "electric bass (finger)"
      \set Staff.instrumentName = "Bajo"
      % S1 (8)
      \repeat unfold 8 { r1 }
      % S2 (8)
      \repeat unfold 2 { \bajo_a }
      % S3 (8)
      \repeat unfold 2 { \bajo_b }
      % S4 (8)
      \repeat unfold 2 { \bajo_c }
      % S5 (8)
      \repeat unfold 2 { \bajo_break }
      % S6 (8)
      \repeat unfold 2 { \bajo_c }
      % S7 (8)
      \repeat unfold 2 { \bajo_b }
      % S8 (8)
      \repeat unfold 2 { \bajo_a }
    }
    \new DrumStaff {
      \set Staff.instrumentName = "Batería"
      % S1 intro hats (8)
      \repeat unfold 8 { \drum_hat }
      % S2 (8)
      \repeat unfold 8 { \drum_a }
      % S3 (8)
      \repeat unfold 8 { \drum_b }
      % S4 (8)
      \repeat unfold 4 { \drum_c }
      % S5 break (8)
      \repeat unfold 2 { \drum_break }
      % S6 (8)
      \repeat unfold 4 { \drum_c }
      % S7 (8)
      \repeat unfold 8 { \drum_b }
      % S8 outro (8)
      \repeat unfold 4 { \drum_a }
      \repeat unfold 4 { \drum_hat }
    }
  >>
  \layout{}
  \midi{}
}
