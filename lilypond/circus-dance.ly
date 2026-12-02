\version "2.24.4"

% Generado por AI: opencode / modelo big-pickle.
% Prompt resumido: tema original estilo "circus dance" bailable,
% inspirado en la vibra circense (sin usar melodias existentes).
% 128 BPM, 4/4, Re menor, 32 compases; acordeon, flauta, guitarra,
% piano, bajo y bateria.

\header {
  title = "Circus Dance"
  composer = "Generado con Big Pickle (opencode)"
}

% ===============================================================
% Estructura (32 compases, 4/4, 128 BPM, Re menor):
%   Intro 4 | Drop A 8 | Break 4 | Drop B 8 | Build 4 | Final 4
% Intro/Drop A : Dm - Bb - F  - C   (i - VI - III - VII)
% Break        : Dm - Bb - C  - A7
% Drop B       : Dm - Bb - Gm - A7  (i - VI - iv - V)
% Build        : Bb - C  - Dm - A7
% Final        : Dm - Bb - C  - Dm
% ===============================================================

% ----------------------- ACORDEON ------------------------------
acordeon = \absolute {
  \clef treble
  \key d \minor
  \time 4/4
  \tempo 4 = 128
  \set Staff.midiInstrument = #"accordion"

  % Intro (4): tacet
  r1 r1 r1 r1

  % Drop A (8): motivo ritmico principal
  d'8 r8 d'8 e'8 f'8 r8 e'8 d'8
  bes'8 r8 bes'8 c''8 d''8 r8 c''8 bes'8
  a'8 r8 a'8 bes'8 c''8 r8 bes'8 a'8
  g'8 r8 g'8 a'8 bes'8 r8 a'8 g'8
  d'8 r8 d'8 e'8 f'8 r8 e'8 d'8
  bes'8 r8 bes'8 c''8 d''8 r8 c''8 bes'8
  a'8 r8 a'8 bes'8 c''8 r8 bes'8 a'8
  g'8 r8 g'8 a'8 bes'8 r8 a'8 g'8

  % Break (4)
  d'''4 a''8 f''8 d''8 f''8 a''4
  bes''4 f''8 d''8 bes'8 d''8 f''4
  c'''4 g''8 e''8 c''8 e''8 g''4
  a'8 cis''8 e''8 cis''8 a'4 r4

  % Drop B (8): motivo descendente y sincopado
  a''4 f''8 d''8 a''8 f''8 d''4
  bes''4 g''8 d''8 bes''8 g''8 d''4
  g''4 d''8 bes'8 g''8 d''8 bes'4
  a''4 e''8 cis''8 a''8 e''8 cis''4
  a''4 f''8 d''8 a''8 f''8 d''4
  bes''4 g''8 d''8 bes''8 g''8 d''4
  g''4 d''8 bes'8 g''8 d''8 bes'4
  a''4 e''8 cis''8 a''8 e''8 cis''4

  % Build (4): corcheas ascendentes
  bes'8 d''8 f'8 d''8 bes'8 d''8 f'8 d''8
  c''8 e''8 g'8 e''8 c''8 e''8 g'8 e''8
  d''8 f''8 a'8 f''8 d''8 f''8 a'8 f''8
  a'8 cis''8 e''8 cis''8 a'8 cis''8 e''8 cis''8

  % Final (4)
  d'''4 a''4 f''4 d''4
  bes''4 f''4 d''4 bes'4
  c'''4 g''4 e''4 c''4
  d''1
}

% ------------------------- FLAUTA ------------------------------
flauta = \absolute {
  \clef treble
  \key d \minor
  \time 4/4
  \set Staff.midiInstrument = #"flute"

  % Intro (4): tacet
  r1 r1 r1 r1

  % Drop A (8): tacet, deja respirar el groove
  r1 r1 r1 r1 r1 r1 r1 r1

  % Break (4): riff ritmico
  d''16 e''16 f''16 e''16 d''8 a'8 d''4 r4
  f''16 g''16 a''16 g''16 f''8 d''8 bes'4 r4
  e''16 f''16 g''16 f''16 e''8 c''8 g'4 r4
  a'8 cis''8 e''8 cis''8 a'4 r4

  % Drop B (8): contratiempos
  r8 a''8 r8 a''8 r8 f''8 r8 d''8
  r8 bes''8 r8 bes''8 r8 g''8 r8 d''8
  r8 g''8 r8 g''8 r8 d''8 r8 bes'8
  r8 a''8 r8 a''8 r8 e''8 r8 cis''8
  r8 a''8 r8 a''8 r8 f''8 r8 d''8
  r8 bes''8 r8 bes''8 r8 g''8 r8 d''8
  r8 g''8 r8 g''8 r8 d''8 r8 bes'8
  r8 a''8 r8 a''8 r8 e''8 r8 cis''8

  % Build (4): tacet
  r1 r1 r1 r1

  % Final (4)
  d''1 r1 r1 r1
}

% ------------------------ GUITARRA -----------------------------
gtrDm    = { r8 <d' f' a'>8 r8 <d' f' a'>8 r8 <d' f' a'>8 r8 <d' f' a'>8 }
gtrBes   = { r8 <bes d' f'>8 r8 <bes d' f'>8 r8 <bes d' f'>8 r8 <bes d' f'>8 }
gtrF     = { r8 <f a c'>8 r8 <f a c'>8 r8 <f a c'>8 r8 <f a c'>8 }
gtrC     = { r8 <c e g>8 r8 <c e g>8 r8 <c e g>8 r8 <c e g>8 }
gtrGm    = { r8 <g bes d'>8 r8 <g bes d'>8 r8 <g bes d'>8 r8 <g bes d'>8 }
gtrAsept = { r8 <a cis' e' g'>8 r8 <a cis' e' g'>8 r8 <a cis' e' g'>8 r8 <a cis' e' g'>8 }

guitarra = \absolute {
  \clef "treble_8"
  \key d \minor
  \time 4/4
  \set Staff.midiInstrument = #"acoustic guitar (nylon)"

  % Intro (4): tacet
  r1 r1 r1 r1

  % Drop A (8)
  \gtrDm \gtrBes \gtrF \gtrC
  \gtrDm \gtrBes \gtrF \gtrC

  % Break (4): tacet
  r1 r1 r1 r1

  % Drop B (8)
  \gtrDm \gtrBes \gtrGm \gtrAsept
  \gtrDm \gtrBes \gtrGm \gtrAsept

  % Build (4)
  \gtrBes \gtrC \gtrDm \gtrAsept

  % Final (4)
  \gtrDm \gtrBes \gtrC <d' f' a'>1
}

% -------------------------- PIANO ------------------------------
pDm     = { <a' d'' f''>2 <a' d'' f''>2 }
pBes    = { <bes' d'' f''>2 <bes' d'' f''>2 }
pF      = { <a' c'' f''>2 <a' c'' f''>2 }
pC      = { <g' c'' e''>2 <g' c'' e''>2 }
pGm     = { <g' bes' d''>2 <g' bes' d''>2 }
pAsept  = { <a' cis'' e'' g''>2 <a' cis'' e'' g''>2 }

piano = \absolute {
  \clef treble
  \key d \minor
  \time 4/4
  \set Staff.midiInstrument = #"acoustic grand"

  % Intro (4)
  \pDm \pBes \pF \pC

  % Drop A (8)
  \pDm \pBes \pF \pC
  \pDm \pBes \pF \pC

  % Break (4)
  \pDm \pBes \pC \pAsept

  % Drop B (8)
  \pDm \pBes \pGm \pAsept
  \pDm \pBes \pGm \pAsept

  % Build (4)
  \pBes \pC \pDm \pAsept

  % Final (4)
  \pDm \pBes \pC \pDm
}

% -------------------------- BAJO --------------------------------
bassDm    = { d,4 a,4 d,4 a,4 }
bassBes   = { bes,4 f4 bes,4 f4 }
bassF     = { f,4 c4 f,4 c4 }
bassC     = { c,4 g,4 c,4 g,4 }
bassGm    = { g,4 d4 g,4 d4 }
bassAsept = { a,4 e4 a,4 e4 }

bajo = \absolute {
  \clef bass
  \key d \minor
  \time 4/4
  \set Staff.midiInstrument = #"tuba"

  % Intro (4)
  \bassDm \bassBes \bassF \bassC

  % Drop A (8)
  \bassDm \bassBes \bassF \bassC
  \bassDm \bassBes \bassF \bassC

  % Break (4)
  \bassDm \bassBes \bassC \bassAsept

  % Drop B (8)
  \bassDm \bassBes \bassGm \bassAsept
  \bassDm \bassBes \bassGm \bassAsept

  % Build (4)
  \bassBes \bassC \bassDm \bassAsept

  % Final (4)
  \bassDm \bassBes \bassC \bassDm
}

% ------------------------- BATERIA ------------------------------
hats      = \drummode { \repeat unfold 8 { hh8 } }
groove    = \drummode { <bd hh>8 hh8 <bd sn hh>8 hh8 <bd hh>8 hh8 <bd sn hh>8 hh8 }
fill      = \drummode { bd8 bd8 sn8 sn8 sn8 sn8 tomh8 toml8 }
breakBeat = \drummode { bd8 r8 sn8 r8 bd8 sn8 bd8 r8 }
buildBeat = \drummode { bd4 bd4 sn4 sn4 }
buildFill = \drummode { \repeat unfold 8 { sn16 } \repeat unfold 4 { tomh16 } \repeat unfold 4 { toml16 } }
crashHit  = \drummode { cymc4 <bd sn>4 r2 }

bateria = \drummode {
  \time 4/4

  % Intro (4)
  \hats
  \hats
  \groove
  \fill

  % Drop A (8)
  \repeat unfold 7 { \groove }
  \fill

  % Break (4)
  \breakBeat
  \breakBeat
  \breakBeat
  \fill

  % Drop B (8)
  \repeat unfold 7 { \groove }
  \fill

  % Build (4)
  \buildBeat
  \buildBeat
  \buildBeat
  \buildFill

  % Final (4)
  \groove
  \groove
  \groove
  \crashHit
}

% --------------------------- SCORE -----------------------------
\score {
  <<
    \new Staff {
      \set Staff.instrumentName = "Acordeón"
      \acordeon
    }

    \new Staff {
      \set Staff.instrumentName = "Flauta"
      \flauta
    }

    \new Staff {
      \set Staff.instrumentName = "Guitarra"
      \guitarra
    }

    \new Staff {
      \set Staff.instrumentName = "Piano"
      \piano
    }

    \new Staff {
      \set Staff.instrumentName = "Bajo"
      \bajo
    }

    \new DrumStaff {
      \set DrumStaff.instrumentName = "Batería"
      \bateria
    }
  >>
  \layout {}
  \midi {}
}
