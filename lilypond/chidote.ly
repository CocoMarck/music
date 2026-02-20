\version "2.24.1"

\header {
  title = "Chidote"
  composer = "Jean Abraham Chacón Candanosa"
}
\score {
  <<
    \new Staff {
      \tempo 4 = 140
      \time 4/4
      \clef treble
      \set Staff.instrumentName = "acordes"
      
      \repeat unfold 3{
        c''8 r8 \chordmode{c'} r8 e''8 r8 \chordmode{c'} r8
        g'8 r8 \chordmode{g} r8 g'8 r8 \chordmode{g} r8
        d''8 r8 \chordmode{d'} r8 d''8 r8 \chordmode{d'} r8
        g'8 r8 \chordmode{g} r8 g'8 r8 \chordmode{g} r8
      }
    }
    
    \new Staff {
      \tempo 4 = 140
      \time 4/4
      \clef treble
      \set Staff.instrumentName = "medios"
      
      \repeat unfold 4{r1}
      
      \repeat unfold 2{
        \repeat unfold 2{ c''8 r8 g'8 r8 }
        \repeat unfold 2{ d''8 r8 b'8 r8 }
        \repeat unfold 2{ d''8 r8 a'8 r8 }
        \repeat unfold 2{ d''8 r8 b'8 r8 }
      }
    }
    
    \new Staff {
      \tempo 4 = 140
      \time 4/4
      \clef treble
      \set Staff.instrumentName = "agudos"
      
      \repeat unfold 8{r1}
      \repeat unfold 1{
        \repeat unfold 2{c''4 r8}
        \repeat unfold 2{b'4 r8}
        \repeat unfold 2{a'4 r8}
        \repeat unfold 2{b'4 r8}
      }
    }
  >>
  \layout{}
  \midi{}
}