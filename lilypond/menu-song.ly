\version "2.24.1"

\header { title="Menu song" composer="Jean Abraham Chacón Candanosa" }

% **Acordes** (uno por compás, ciclo de 4): **Am – F – C – G**.
pad_chords = \fixed c, { \chordmode {a1:m f1 c1 g1:m} }

% **Arpegio (el "robot")** 4 notas por compás/acorde.
% Am: A4 C5 E5 C5
% F: A4 C5 F5 C5
% C: G4 C5 E5 C5
% G: G4 B4 D5 B4
arpeggio = \fixed c' {
    {a4 c4 e4 c4} {a4 c4 e4 c4} {g4 c4 e4 c4} {g4 b4 d4 b4} }


% **Percusión:** bombo en los tiempos 1 y 3, caja o palmada en 2 y 4, hi-hat cerrado en corcheas.
drum_todo = \drummode{
    bd8 hh8 sn8 hh8 bd8 hh8 sn8 hh8}
drum_hh = \drummode{
    hh8 hh8 hh8 hh8 hh8 hh8 hh8 hh8}
drum_hh_sn = \drummode{
    hh8 hh8 sn8 hh8 hh8 hh8 sn8 hh8}

% **Bajo:** la nota raíz de cada acorde, en negras, con onda cuadrada o sierra suave.
bass_notes = \fixed c, {
    \repeat unfold 4 {a4} \repeat unfold 4 {f4} \repeat unfold 4 {c4} 
    \repeat unfold 4 {g4}}

% **Estructura** (16 compases en bucle):
% **Compases 1–8:** pad, hi-hat y bajo; el bombo entra al compás 5.
% **Compases 9–16:** todo, más el arpegio y la caja.
% **Final:** al volver al compás 1 baja la densidad, y ese "respiro" hace natural el bucle.


\score {
    <<
        \new Staff {
            \tempo 4 = 120
            \time 4/4
            \clef bass
            \set Staff.instrumentName = "Pad"
            \set Staff.midiInstrument = #"pad 4 (choir)"

            \repeat unfold 5 { \pad_chords }
        }
        \new Staff {
            \clef bass
            \set Staff.instrumentName = "Bajo"
            \set Staff.midiInstrument = #"synth bass 1"
            \repeat unfold 5 { \bass_notes }
        }

        \new Staff {
            \clef treble
            \set Staff.instrumentName = "Lead"
            \set Staff.midiInstrument = #"lead 1 (square)"
            
            \repeat unfold 8 { r1 }
            \repeat unfold 2 { \arpeggio }
            \repeat unfold 4 { r1 }
        }

        \new DrumStaff \drummode {
            \set Staff.instrumentName="Batería"
            \repeat unfold 4 { \drum_hh }
            \repeat unfold 4 { \drum_hh_sn }
            \repeat unfold 8 { \drum_todo }
            \repeat unfold 3 { \drum_hh_sn }
            \drum_hh
        }
    >>
    \layout{}
    \midi{}
}