\version "2.24.1"

% Generado por AI: opencode / modelo big-pickle.
% Prompt resumido: instrumental trap con drop, en Do# menor a 140 BPM;
% reproducir audio y abrir el PDF generado.

\header {
  title = "Trap Drop"
  composer = "Generado con Big Pickle (opencode)"
}

% ---------------------------------------------------------------
% Estructura (44 compases, 4/4, 140 BPM):
%   Intro 8 | Build 4 | Drop 16 | Break 4 | Drop 2 (8) | Outro 4
% Progresión: C#m - A - E - B (i - VI - III - VII de Do# menor)
% ---------------------------------------------------------------

% Pad
pad_prog = \fixed c {
  \chordmode { cis1:m a1 e1 b1 }
}

% 808 / Bajo
bass_prog = \fixed c, {
  cis4. cis8 cis2
  a4. a8 a2
  e4. e8 e2
  b4. b8 b2
}

% Lead: motivo oscuro de 4 compases
drop_motif = \fixed c' {
  cis''4 e''8 cis''8 b'4 gis'4
  a'4 b'8 a'8 gis'4 e'4
  e''4 gis'8 e''8 b'4 gis'4
  fis''4 e''8 dis''8 b'4 dis''4
}

break_lead = \fixed c' {
  cis''1 a'1 e''1 b'1
}

outro_lead = \fixed c' {
  cis''2 r2 a'2 r2 e''2 r2 r1
}

% Batería: hi-hats
hatsEighth = \drummode { \repeat unfold 8 { hh8 } }
hatsSixteenth = \drummode { \repeat unfold 16 { hh16 } }
hats_roll = \drummode {
  \repeat unfold 8 { hh16 }
  \tuplet 3/2 { hh16 hh16 hh16 }
  \tuplet 3/2 { hh16 hh16 hh16 }
  hh16 hh16
}

% Batería: bombo y caja (feel half-time)
ks_light = \drummode { bd4 r4 sn4 r4 }
ks_a = \drummode { bd4 r8 bd8 sn4 bd8 r8 }
ks_b = \drummode { bd4 bd8 bd8 sn4 r4 }
ks_c = \drummode { bd4 r8 bd8 sn4 sn8 sn8 }
ks_buildTwo = \drummode { bd4 bd8 bd8 sn4 r4 }
ks_buildThree = \drummode { \repeat unfold 8 { sn8 } }
ks_buildFour = \drummode {
  \tuplet 3/2 { sn8 sn8 sn8 }
  \tuplet 3/2 { sn8 sn8 sn8 }
  \tuplet 3/2 { sn8 sn8 sn8 }
  \tuplet 3/2 { sn8 sn8 sn8 }
}
ks_outro = \drummode { bd4 r2. }

\score {
  <<
    % Pad
    \new Staff {
      \tempo 4 = 140
      \time 4/4
      \clef treble
      \set Staff.instrumentName = "Pad"
      \set Staff.midiInstrument = #"pad 2 (warm)"
      \repeat unfold 11 { \pad_prog }
    }

    % 808 / Bajo
    \new Staff {
      \time 4/4
      \clef bass
      \set Staff.instrumentName = "808"
      \set Staff.midiInstrument = #"synth bass 1"
      \repeat unfold 11 { \bass_prog }
    }

    % Lead
    \new Staff {
      \time 4/4
      \clef "treble^8"
      \set Staff.instrumentName = "Lead"
      \set Staff.midiInstrument = #"lead 2 (sawtooth)"
      \repeat unfold 8 { r1 }
      \repeat unfold 4 { r1 }
      \repeat unfold 4 { \drop_motif }
      \break_lead
      \repeat unfold 2 { \drop_motif }
      \outro_lead
    }

    % Batería
    \new DrumStaff <<
      \new DrumVoice {
        \voiceOne
        \repeat unfold 4 { r1 }
        \repeat unfold 4 { \ks_light }
        \ks_light \ks_buildTwo \ks_buildThree \ks_buildFour
        \repeat unfold 4 { \ks_a \ks_a \ks_b \ks_a }
        \repeat unfold 4 { r1 }
        \repeat unfold 2 { \ks_b \ks_a \ks_c \ks_a }
        \ks_outro \ks_outro r1 r1
      }
      \new DrumVoice {
        \voiceTwo
        \repeat unfold 8 { \hatsEighth }
        \hatsSixteenth \hatsSixteenth \hatsSixteenth \hats_roll
        \repeat unfold 4 { \hatsSixteenth \hatsSixteenth \hats_roll \hatsSixteenth }
        \repeat unfold 4 { r1 }
        \repeat unfold 2 { \hatsSixteenth \hats_roll \hatsSixteenth \hats_roll }
        \hatsEighth \hatsEighth r1 r1
      }
    >>
  >>
  \layout{}
  \midi{}
}
