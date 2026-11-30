\version "2.24.1"

\header { title="Menu song" composer="Jean Abraham Chacón Candanosa" }

% **Acordes** (uno por compás, ciclo de 4): **Am – F – C – G**.
pad_chords = \chordmode {a1:m f1 c1 g1:m}

\score {
    <<
        \new Staff {
            \tempo 4 = 120
            \time 4/4
            \clef treble
            \set Staff.instrumentName = "Acordes Pad"
            \set Staff.midiInstrument = #"pad 2 (warm)"

            \repeat unfold 3 { \pad_chords }
        }
    >>
    \layout{}
    \midi{}
}