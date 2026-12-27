\version "2.24.4"


acordes = \fixed c,, \chordmode{
    \repeat unfold 2 {g2 c2}
    g2 d2
    \repeat unfold 2 {g2 c2}
    g2 d2
    g2 g2 
}

\header {
    title = "En medio de la congregación"
}
\score {
    <<
        \new Staff {
            \tempo 4 = 120
            \time 4/4
            \clef bass

            \set Staff.midiInstrument = "recorder"

            \acordes
        }
    >>
    \layout{}
    \midi{}
}