\version "2.24.4"

% Melodías felices
%% Con ligamiento de notas, para mejor fluidez.
%% A: Simple
melodia_a = \fixed c'' {
    c4 r8 {d2 ~ d8}
    c1 
    c4 r8 {a,2 ~ a,8}
    f1 }

%% B: Sigue simple, más ritmo, mismo contorno.
melodia_b = \fixed c'' {
    c8 r8 d8 r8 d8 r8 f4
    c1 
    c8 r8 d8 r8 a,8 r8 c4 
    f1}

%% C: evolución AI
%%% Uso de tercera tercera (E), subir a G quita, y resuelva a C tónica.
melodia_c = \fixed c'' {
    c8 d8 e8 f8 e8 d8 c4 |
    a,8 c8 d8 e8 d4 c4 |
    c8 d8 e8 g8 f8 e8 d4 |
    c2. r4 }

%% D: variante
melodia_d = \fixed c'' {
    c4 d4 d4 f4 
    g4 f4 d2 
    d4 f4 c2 }

%% F
melodia_f = \fixed c'' {
    c8 d8 d8 f8 g8 f8 d4
    d8 f8 c8 f8 g8 f8 d4 }

% Bajo
%%%% Raíces progresión de acordes `C`: `I-vi-IV-V-I`
%% A: Notas largas
bajo_a = \fixed c {
    c4 r8 c8 ~ c2 |
    c4 r8 c8 ~ c2 |
    a,4 r8 a,8 ~ a,2 |
    f,4 r8 f,8 ~ f,2 |
}

%% B: Máxima velocidad
bajo_b = \fixed c {
    c8 r8 c8 r8 g,8 r8 g,8 r8
    c2 r2
    c8 r8 c8 r8 f,8 r8 f,8 r8
    f2 r2 }

%% C: Velocidad intermedia. 
bajo_c = \fixed c {
    c8 r4 c8 r8 c8 r4
    a,8 r4 a,8 r8 a,8 r4
    f,8 r4 f,8 r8 g,8 r8 g,8
    c2 r2 }

%% D
bajo_d = \fixed c {
    c4 r4 f4 g4
    g4 r4 f4 r4
    f4 r4 c4 r4}

%% F
bajo_f = \fixed c {
    c4 c4 g4 c4
    f4 f4 g4 c4}

% Percusión
%% A: Base
drum_a = \drummode {
    bd8 r8 sn8 bd8 r8 bd8 sn8 r8 }

%% A: Base con hh
drum_b = \drummode {
    bd8 hh8 sn8 bd8 hh8 bd8 sn8 hh8 }    

%% C: Enfoque en hh
drum_c = \repeat unfold 2 { 
    \drummode {
        bd8 hh8 sn8 hh8 bd8 hh8 sn8 hh8 
        bd8 hh8 sn8 hh8 hh8 bd8 sn8 hh8}
    }

%% D
drum_d = \drummode {
    bd4 hh4 bd4 hh4 
    sn4 hh4 bd4 r4
    bd4 hh4 bd4 r4}

%% F
drum_f = \repeat unfold 2 { \drum_b }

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

            \set Staff.midiInstrument = "synthbrass 1"
            \set Staff.instrumentName = "Melodia"

            \repeat unfold 2 { \melodia_a }
            \repeat unfold 3 { \melodia_b }
            \repeat unfold 3 { \melodia_d }
            \repeat unfold 6 { \melodia_f }
            \repeat unfold 3 { \melodia_c }
        }
        \new Staff {
            \clef bass
            \set Staff.midiInstrument = "slap bass 1"
            \set Staff.instrumentName = "Bajo"
            
            \repeat unfold 4 { r1 }
            \repeat unfold 1 { \bajo_a }
            \repeat unfold 3 { \bajo_b }
            
            \repeat unfold 3 { r1 }
            \repeat unfold 2 { \bajo_d }
            
            \repeat unfold 6 { \bajo_f }
            
            \repeat unfold 3 { \bajo_c }
        }
        \new DrumStaff {
            \set Staff.instrumentName = "Batería"

            \repeat unfold 4 { r1 }
            \repeat unfold 8 { \drum_a }
            \repeat unfold 8 { \drum_b }
            
            \repeat unfold 3 { r1 }
            \repeat unfold 2 { \drum_d }
            
            \repeat unfold 6 { \drum_f }
            
            \repeat unfold 3 { \drum_c }
        }
    >>
    \layout{}
    \midi{}
}