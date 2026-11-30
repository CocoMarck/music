\version "2.24.1"

acordes=\chordmode{
  f,4 f,4 a,4:m  a,4:m g,4 g,4 e,4:m e,4:m
}
% Fa, La menor Sol, Mi menor

melodia_parte_uno = {
  f'8 r8 r4 
  a'8 r8 r4 
  g'8 r8 r4 
  e'8 r8 r4 
}
melodia_parte_dos = {
  f'8 r8 f'8 r8
  a'8 r8 a'8 r8
  g'8 r8 g'8 r8
  e'8 r8 e'8 r8
}

melodia_parte_tres = {
  f'8 r8 a'8 r8
  a'8 r8 c''8 r8
  g'8 r8 b'8 r8
  e'8 r8 g'8 r8
}
melodia_parte_cuatro = {
  f'8 r8 a'8 d'8
  a'8 r8 c''8 d'8
  g'8 r8 b'8 d'8
  e'8 r8 g'8 d'8
}

% Repeticiones
repeat_uno = 1
repeat_dos = 1
repeat_tres = 1
repeat_cuatro = 2


\header {
  title="Fue mi amigo gato"
  composer="Jean Abraham Chacón Candanosa"
}
\score {
  <<
    \new Staff{
      \tempo 4 = 90
      \time 4/4
      \clef treble
      \set Staff.midiInstrument = "banjo"
      
      \repeat unfold \repeat_uno {
        \melodia_parte_uno
      }
      \repeat unfold \repeat_dos {
        \melodia_parte_dos
      }
      
      \repeat unfold \repeat_tres {
        \melodia_parte_tres
      }
      \repeat unfold \repeat_cuatro {
        \melodia_parte_cuatro
      }
    }
    \new Staff{
      \clef bass
      
      \repeat unfold \repeat_uno {
        \acordes
      }
      \repeat unfold \repeat_dos {
        \acordes
      }
      
      \repeat unfold \repeat_tres {
        \acordes
      }
      
      \repeat unfold \repeat_cuatro {
        \acordes
      }
    }
  >>
  \layout{}
  \midi{}
}