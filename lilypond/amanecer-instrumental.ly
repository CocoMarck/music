\version "2.24.4"

% Generado por AI: opencode / modelo big-pickle.
% Prompt resumido: instrumental original para piano, guitarra, flauta
% y bateria; Re mayor, 100 BPM, estructura Intro-A-B-A'-Final.
% Composicion nueva, no basada en ninguna cancion existente.

\header {
  title = "Amanecer"
  composer = "Generado con Big Pickle (opencode)"
}

% ===============================================================
% Estructura (24 compases, 4/4, 100 BPM, Re mayor):
%   Intro 4 | A 8 | B 4 | A' 4 | Final 4
% Intro/A/A' : D - A - Bm - G   (I - V - vi - IV)
% B          : G - A - F#m - Bm (IV - V - iii - vi)
% Final      : G - A7 - D - D
% ===============================================================

% ------------------------- FLAUTA ------------------------------
flauta = \absolute {
  \clef treble
  \key d \major
  \time 4/4
  \tempo 4 = 100
  \set Staff.midiInstrument = #"flute"

  % Intro (4): tacet
  r1 r1 r1 r1

  % A (8): melodia principal
  a'4 d''4 fis''4 a''4
  g''4 e''4 cis''4 e''4
  fis''4 d''4 b'4 d''4
  g''4 b''4 a''4 g''4
  fis''4 e''4 d''4 a'4
  e''4 g''4 fis''4 e''4
  d''4 g''4 b''4 a''4
  a''2 g''2

  % B (4): contraste, registro mas agudo
  b''4 a''4 g''4 d''4
  e''4 fis''4 g''4 a''4
  fis''4 a''4 cis'''4 a''4
  b''4 a''4 fis''4 d''4

  % A' (4): variacion
  d'''4 a''4 fis''4 d''4
  e''4 g''4 fis''4 e''4
  d''4 fis''4 b''4 a''4
  g''2 b''2

  % Final (4): cierre
  b''2 a''2
  g''2 e''2
  fis''2 d''2
  d''1
}

% ------------------------- GUITARRA ----------------------------
gtrD   = { d'8 a'8 fis'8 a'8 d''8 a'8 fis'8 a'8 }
gtrA   = { a'8 e'8 cis'8 e'8 a'8 e'8 cis'8 e'8 }
gtrBm  = { b'8 fis'8 d'8 fis'8 b'8 fis'8 d'8 fis'8 }
gtrG   = { g'8 d'8 b'8 d'8 g'8 d'8 b'8 d'8 }
gtrFsm = { fis'8 cis'8 a'8 cis'8 fis'8 cis'8 a'8 cis'8 }
gtrAsept  = { a'8 e'8 cis'8 g'8 a'8 e'8 cis'8 g'8 }

guitarra = \absolute {
  \clef "treble_8"
  \key d \major
  \time 4/4
  \set Staff.midiInstrument = #"acoustic guitar (nylon)"

  % Intro (4)
  \gtrD \gtrA \gtrBm \gtrG

  % A (8)
  \gtrD \gtrA \gtrBm \gtrG
  \gtrD \gtrA \gtrG \gtrA

  % B (4)
  \gtrG \gtrA \gtrFsm \gtrBm

  % A' (4)
  \gtrD \gtrA \gtrBm \gtrG

  % Final (4)
  \gtrG \gtrAsept \gtrD \gtrD
}

% --------------------------- PIANO -----------------------------
pD   = { <d' fis' a'>2 <d' fis' a'>2 }
pA   = { <cis' e' a'>2 <cis' e' a'>2 }
pBm  = { <d' fis' b'>2 <d' fis' b'>2 }
pG   = { <d' g' b'>2 <d' g' b'>2 }
pFsm = { <cis' fis' a'>2 <cis' fis' a'>2 }
pAsept  = { <cis' e' g'>2 <cis' e' g'>2 }

bD   = { d,1 }
bA   = { a,1 }
bBm  = { b,1 }
bG   = { g,1 }
bFsm = { fis,1 }
bAsept  = { a,1 }

pianoDerecha = \absolute {
  \clef treble
  \key d \major
  \time 4/4
  \set Staff.midiInstrument = #"acoustic grand"

  % Intro (4)
  \pD \pA \pBm \pG

  % A (8)
  \pD \pA \pBm \pG
  \pD \pA \pG \pA

  % B (4)
  \pG \pA \pFsm \pBm

  % A' (4)
  \pD \pA \pBm \pG

  % Final (4)
  \pG \pAsept \pD \pD
}

pianoIzquierda = \absolute {
  \clef bass
  \key d \major
  \time 4/4
  \set Staff.midiInstrument = #"acoustic grand"

  % Intro (4)
  \bD \bA \bBm \bG

  % A (8)
  \bD \bA \bBm \bG
  \bD \bA \bG \bA

  % B (4)
  \bG \bA \bFsm \bBm

  % A' (4)
  \bD \bA \bBm \bG

  % Final (4)
  \bG \bAsept \bD \bD
}

% -------------------------- BATERIA ----------------------------
hats   = \drummode { hh8 hh8 hh8 hh8 hh8 hh8 hh8 hh8 }
groove = \drummode { bd8 hh8 sn8 hh8 bd8 bd8 sn8 hh8 }
fill   = \drummode { bd8 bd8 sn8 sn8 sn8 tomh8 toml8 sn8 }
crash  = \drummode { cymc4 r4 bd4 r4 }

bateria = \drummode {
  \time 4/4

  % Intro (4)
  \hats
  \hats
  \groove
  \fill

  % A (8)
  \repeat unfold 7 { \groove }
  \fill

  % B (4)
  \repeat unfold 3 { \groove }
  \fill

  % A' (4)
  \repeat unfold 4 { \groove }

  % Final (4)
  \groove
  \groove
  \crash
  r1
}

% --------------------------- SCORE -----------------------------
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

    \new PianoStaff <<
      \set PianoStaff.instrumentName = "Piano"
      \new Staff { \pianoDerecha }
      \new Staff { \pianoIzquierda }
    >>

    \new DrumStaff {
      \set DrumStaff.instrumentName = "Batería"
      \bateria
    }
  >>
  \layout {}
  \midi {}
}
