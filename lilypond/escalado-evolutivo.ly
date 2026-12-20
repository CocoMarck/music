\version "2.24.4"

% Melodía feliz
% Con ligamiento de notas, para mejor fluidas.
melodia_simple = \fixed c'' {
    c4 r8 {d2 ~ d8}
    c1 
    c4 r8 {a,2 ~ a,8}
    f1 }

melodia = \fixed c'' {
    c8 r8 d8 r8 d8 r8 f4
    c1 
    c8 r8 d8 r8 a,8 r8 c4 
    f1}

% Bajo
bajo = \fixed c {
    g8 r8 g8 r8 a8 r8 a8 r8
    g2 r2
    g8 r8 g8 r8 e8 r8 e8 r8
    c2 r2 }

% Percusión
drum_base = \drummode {
    bd8 r8 sn8 bd8 r8 bd8 sn8 r8 }

% Partituras
\header {
    title = "Escalado evolutivo"
    composer = "Jean Abraham Chacón Candanosa" }
\score {
    <<
        \new Staff {
            \tempo 4 = 120
            \time 4/4
            \clef treble

            \set Staff.midiInstrument = "synth voice"
            \set Staff.instrumentName = "Melodia"

            \repeat unfold 1 { \melodia_simple }
            \repeat unfold 1 { \melodia }
        }
        \new Staff {
            \clef bass
            \set Staff.midiInstrument = "contrabass"
            \set Staff.instrumentName = "Bajo"
            
            \repeat unfold 2 { \bajo }
        }
        \new DrumStaff {
            \set Staff.instrumentName = "Batería"

            \repeat unfold 8 { \drum_base }
        }
    >>
    \layout{}
    \midi{}
}