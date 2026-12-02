\version "2.24.4"

% Generado por AI: opencode / modelo big-pickle.
% Prompt resumido: cancion original enfocada en ritmo de bateria, con
% armonicos (tecnica + color) de piano, flauta y guitarra; Re menor,
% 108 BPM. Melodia nueva, no basada en ninguna cancion existente.

\header {
  title = "Pulso Armónico"
  composer = "Generado con Big Pickle (opencode)"
}

% ===============================================================
% Estructura (32 compases, 4/4, 108 BPM, Re menor):
%   Intro 4 | A 8 | B 8 | Break 4 | A' 4 | Final 4
% A : Dm - Bes - Gm - A7  (i - VI - iv - V)  x2
% B : F  - C   - Gm - A7  (III - VII - iv - V) x2
% Break : bateria en sensacion 3:2 sobre pedal de Re
% El ritmo es el eje; piano/guitarra/flauta aportan color armonico.
% ===============================================================

% ------------------------- FLAUTA ------------------------------
flauta = \absolute {
  \clef treble
  \key d \minor
  \time 4/4
  \tempo 4 = 108
  \set Staff.midiInstrument = #"flute"

  % Intro (4): tacet
  r1 r1 r1 r1

  % A (8): tacet, deja respirar al groove
  r1 r1 r1 r1 r1 r1 r1 r1

  % B (8): melodia principal
  a'4 c''4 f''4 a''4
  g''4 e''4 c''2
  bes''4 a''4 g''4 f''4
  e''4 cis''4 a'2
  a'4 c''4 f''4 a''4
  c'''4 b''4 g''2
  bes''4 a''4 g''4 d''4
  e''2 a''2

  % Break (4): tacet
  r1 r1 r1 r1

  % A' (4): notas largas sobre los armonicos de guitarra
  d'''2 a''2
  bes''2 f''2
  d'''2 bes''2
  cis'''2 a''2

  % Final (4): destello agudo y silencio
  d'''1\pp r1 r1 r1
}

% ------------------------- GUITARRA ----------------------------
% Voz 1: armonicos naturales (diamante)
gtrArmonicos = \absolute {
  % Intro (4): pickup al final
  r1 r1 r1
  d''4\harmonic a''4\harmonic d'''4\harmonic a''4\harmonic

  % A (8)
  d''4\harmonic a''4\harmonic d'''4\harmonic a''4\harmonic
  bes''4\harmonic f'''4\harmonic bes'''4\harmonic f'''4\harmonic
  g''4\harmonic bes''4\harmonic d'''4\harmonic bes''4\harmonic
  a''4\harmonic cis'''4\harmonic e'''4\harmonic cis'''4\harmonic
  d''4\harmonic a''4\harmonic d'''4\harmonic a''4\harmonic
  bes''4\harmonic f'''4\harmonic bes'''4\harmonic f'''4\harmonic
  g''4\harmonic bes''4\harmonic d'''4\harmonic bes''4\harmonic
  a''4\harmonic cis'''4\harmonic e'''4\harmonic cis'''4\harmonic

  % B (8)
  f''4\harmonic a''4\harmonic c'''4\harmonic a''4\harmonic
  c'''4\harmonic g''4\harmonic e'''4\harmonic g''4\harmonic
  g''4\harmonic bes''4\harmonic d'''4\harmonic bes''4\harmonic
  a''4\harmonic cis'''4\harmonic e'''4\harmonic cis'''4\harmonic
  f''4\harmonic a''4\harmonic c'''4\harmonic a''4\harmonic
  c'''4\harmonic g''4\harmonic e'''4\harmonic g''4\harmonic
  g''4\harmonic bes''4\harmonic d'''4\harmonic bes''4\harmonic
  a''4\harmonic cis'''4\harmonic e'''4\harmonic cis'''4\harmonic

  % Break (4): tacet (protagonismo de bateria)
  r1 r1 r1 r1

  % A' (4)
  d''4\harmonic a''4\harmonic d'''4\harmonic a''4\harmonic
  bes''4\harmonic f'''4\harmonic bes'''4\harmonic f'''4\harmonic
  g''4\harmonic bes''4\harmonic d'''4\harmonic bes''4\harmonic
  a''4\harmonic cis'''4\harmonic e'''4\harmonic cis'''4\harmonic

  % Final (4): armonico que se apaga
  d'''1\harmonic r1 r1 r1
}

% Voz 2: chugs apagados (raiz del acorde)
chugD   = { d8 r8 d8 d8 r8 d8 d8 r8 }
chugBes = { bes8 r8 bes8 bes8 r8 bes8 bes8 r8 }
chugG   = { g8 r8 g8 g8 r8 g8 g8 r8 }
chugA   = { a8 r8 a8 a8 r8 a8 a8 r8 }
chugF   = { f8 r8 f8 f8 r8 f8 f8 r8 }
chugC   = { c8 r8 c8 c8 r8 c8 c8 r8 }

gtrChugs = \absolute {
  % Intro (4)
  r1 r1 r1 \chugD

  % A (8)
  \chugD \chugBes \chugG \chugA
  \chugD \chugBes \chugG \chugA

  % B (8)
  \chugF \chugC \chugG \chugA
  \chugF \chugC \chugG \chugA

  % Break (4): pedal de Re, chugs cerrados
  \chugD \chugD \chugD \chugD

  % A' (4)
  \chugD \chugBes \chugG \chugA

  % Final (4)
  d1\pp r1 r1 r1
}

% --------------------------- PIANO -----------------------------
pDm  = { <d' f' a' e''>2 <d' f' a' e''>2 }
pBes = { <bes, d' f' a'>2 <bes, d' f' a'>2 }
pGm  = { <g, bes, d' f'>2 <g, bes, d' f'>2 }
pAsept  = { <a, cis' e' g'>2 <a, cis' e' g'>2 }
pF   = { <f, a, c' g'>2 <f, a, c' g'>2 }
pC   = { <c, e, g, d'>2 <c, e, g, d'>2 }

piano = \absolute {
  \clef treble
  \key d \minor
  \time 4/4
  \set Staff.midiInstrument = #"acoustic grand"

  % Intro (4): tacet
  r1 r1 r1 r1

  % A (8)
  \pDm \pBes \pGm \pAsept
  \pDm \pBes \pGm \pAsept

  % B (8)
  \pF \pC \pGm \pAsept
  \pF \pC \pGm \pAsept

  % Break (4): tacet
  r1 r1 r1 r1

  % A' (4)
  \pDm \pBes \pGm \pAsept

  % Final (4): acorde que sostiene y se apaga
  \pDm \pDm \pDm \pDm
}

% -------------------------- BATERIA ----------------------------
grooveA = \drummode { bd8 bd8 sn8 bd8 bd8 bd8 sn8 bd8 }
fillA   = \drummode { bd8 bd8 sn8 sn8 sn8 bd8 sn8 sn8 }
fillB   = \drummode { tomh8 tomh8 tomml8 tomml8 toml8 toml8 sn8 sn8 }
hatsOcho  = \drummode { hh8 hh8 hh8 hh8 hh8 hh8 hh8 hh8 }
hatsDieciseis = \drummode { \repeat unfold 16 { hh16 } }
tresPulso   = \drummode { \tuplet 3/2 { bd4 bd4 sn4 } \tuplet 3/2 { bd4 sn4 sn4 } }
tresHats  = \drummode { \tuplet 3/2 { hh4 hh4 hh4 } \tuplet 3/2 { hh4 hh4 hh4 } }

batFuerte = \drummode {
  % Voz principal: bombo / caja / toms
  % Intro (4)
  bd4 r4 sn4 r4
  bd4 r4 sn4 r4
  \grooveA
  \fillB

  % A (8)
  \repeat unfold 7 { \grooveA }
  \fillA

  % B (8)
  \repeat unfold 7 { \grooveA }
  \fillB

  % Break (4): 3 contra 2
  \tresPulso
  \tresPulso
  \tresPulso
  \tuplet 3/2 { tomh4 tomml4 toml4 } \tuplet 3/2 { sn4 sn4 sn4 }

  % A' (4)
  \repeat unfold 3 { \grooveA }
  \fillA

  % Final (4)
  bd4 r2.
  r1 r1 r1
}

batCascara = \drummode {
  % Intro (4)
  \hatsOcho \hatsOcho \hatsDieciseis \hatsDieciseis

  % A (8)
  \repeat unfold 8 { \hatsOcho }

  % B (8): mas densidad (16avos)
  \repeat unfold 8 { \hatsDieciseis }

  % Break (4): contratiempo en tresillos
  \tresHats \tresHats \tresHats \tresHats

  % A' (4)
  \repeat unfold 4 { \hatsDieciseis }

  % Final (4)
  hh4 r2.
  r1 r1 r1
}

% --------------------------- SCORE -----------------------------
\score {
  <<
    \new Staff {
      \set Staff.instrumentName = "Flauta"
      \flauta
    }

    \new Staff <<
      \set Staff.instrumentName = "Guitarra"
      \set Staff.midiInstrument = #"acoustic guitar (nylon)"
      \clef "treble_8"
      \key d \minor
      \time 4/4
      \new Voice { \voiceOne \gtrArmonicos }
      \new Voice { \voiceTwo \gtrChugs }
    >>

    \new Staff {
      \set Staff.instrumentName = "Piano"
      \piano
    }

    \new DrumStaff <<
      \set DrumStaff.instrumentName = "Batería"
      \new DrumVoice { \voiceOne \batFuerte }
      \new DrumVoice { \voiceTwo \batCascara }
    >>
  >>
  \layout {}
  \midi {}
}
