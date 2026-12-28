\version "2.24.1"
% Canción improvisada en mi aplicación `FPSLoopstation`. Mi app necesita un refactor (para dejarla mas estable y legible), y un rewrite a kotlin (esta en pykivy).

bass_a = \fixed c { c8 c8 d8 d8 f4 a,4 }

midle_a = \fixed c' { 
    c4 e4 c4 e4 
    c4 e4 c4 a,4 }

high_a = \fixed c'' {
    d8 d8 f8 f8 d8 d8 f8 f8
    d8 d8 f8 f8 d8 d8 a,4
}

drum_a = \drummode {
    bd8 bd8 sn8 bd8 r8 bd8 sn8 bd8}

\header {
    title = "Improvisando en camino"
    composer = "Jean Abraham Chacón Candanosa"
}
\score {
    <<
        \new Staff {
            \tempo 4 = 120
            \time 4/4
            \clef bass
            \set Staff.instrumentName = "Bajo"
            \set Staff.midiInstrument = "acoustic guitar (steel)"

            \repeat unfold 8 {\bass_a}
        }

        \new Staff {
            \clef treble
            \set Staff.instrumentName = "Medio"
            \set Staff.midiInstrument = "acoustic guitar (steel)"

            \repeat unfold 2 {r1}
            \repeat unfold 3 {\midle_a}
        }
        \new Staff {
            \clef treble
            \set Staff.instrumentName = "Agudo"
            \set Staff.midiInstrument = "acoustic guitar (nylon)"


            \repeat unfold 4 {r1}
            \repeat unfold 2 {\high_a}
        }

        \new DrumStaff {
            \set Staff.instrumentName = "Bateria"
            \set Staff.midiInstrument = "power drums"
            \repeat unfold 6 {r1}
            \repeat unfold 2 {\drum_a}
        }
    >>
    \layout{}
    \midi{}
}