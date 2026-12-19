% \clef treble → Clave de sol (usada en instrumentos melódicos como guitarra, piano mano derecha, violín, flauta, etc.).
% \clef bass → Clave de fa (usada para notas graves como bajo, piano mano izquierda, contrabajo, etc.).
% \clef alto → Clave de do en tercera línea (para viola).
% \clef tenor → Clave de do en cuarta línea (para trombones, fagot, etc.)

\version "2.24.1"


melodia_main = {
  a'8 b'8 a'8 b'8 g'8 d'8 
  f'16 r16 f'16 r16
  ais'8 c''8 a'8 c'8 g'8 d'8 r4
}
second_melody = {
  a'8 b'8 a'8 b'8 g'8 d'8 g'8 r8 % 1
  r2 
  a'8 c''8 g'8 r8 a'8 b'8 a'8 b'8 g'8 d'8 g'8 r8 % 2
  r2
  g'8 d'8 g'8 r8 %3
  a'8 b'8 a'8 b'8 g'8 d'8 g'8 r8 % 3
  r2 g'8 a'8 g'8 r8
}
third_melody = {
  r8 g'8 r8 g'8 r8 g'8 r8 g'8
  r4 r8 d'8 r8 d'8 r8 d'8
  r8 d'8 r8 d'8 r8 d'8 r8 d'8
  r4 r8 g'8 r8 g'8 r8 g'8
}

% Acompañante de melodia
first_aditional_melody = {
  r8 a'8 r8 a'8 r8 a'8 r8 a'8
  r8 a'8 r8 a'8 r8 a'8 r8 a'8
}
second_aditional_melody = {
  r8 b'8 r8 b'8 r8 g'8 r8 g'8
  
  r2 r8 g'8 r8 g'8 r8 b'8 r8 b'8 r8 g'8 r8 g'8
  
  r2 r8 g'8 r8 g'8 r8 b'8 r8 b'8 r8 g'8 r8 g'8
  
  r2 r8 g'8 r8 g'8
  
}
third_aditional_melody = {
  r8 b'8 r8 b'8 r8 b'8 r8 b'8
  r4 r8 g'8 r8 g'8 r8 g'8
  r8 g'8 r8 g'8 r8 g'8 r8 g'8
  r4 r8 b'8 r8 b'8 r8 b'8
}

% Acorde
first_chord = \chordmode {
  e,8 r8 e,8 r8 c,8 r8 c,8 r8
  e,8 r8 e,8 r8 c,8 r8 e,8 r8
}
second_chord = \chordmode {
  r8 b,8 r8 b,8 r8 g,8 r8 g,8
  r8 b,8 r8 b,8 r8 g,8 r8 g,8
}
third_chord = { %\chordmode {
  r8 b,8 r8 b,8 r8 b,8 r8 b,8
  r4 r8 b,8 r8 b,8 r8 b,8
  r8 b,8 r8 b,8 r8 b,8 r8 b,8
  r4 r8 b,8 r8 b,8 r8 b,8
  r8 b,8 r8 b,8 r8 b,8 r8 b,8
  r4 r8 b,8 r8 b,8 r8 b,8
}
forth_chord = {
  r8 a,8 r8 a,8 r8 a,8 r8 a,8
  r4 r8 a,8 r8 a,8 r8 a,8
  r8 a,8 r8 a,8 r8 a,8 r8 a,8
  r4 r8 a,8 r8 a,8 r8 a,8
}

% Bateria
inital_durm = \drummode{
  bd8 r8 r4 bd8 r8 r4
  bd8 r8 r4 bd8 r8 r4
}
first_drum = \drummode{
  bd8 hh16 r16 hh16 r16 hh16 snare16 r8 hh16 r16 bd16 r16 bd16 r16
        
  bd8 hh16 r16 hh16 r16 hh16 snare16 r8 hh16 r16 bd16 r16 bd16 r16
}
pass_drum = \drummode{
  bd8 snare8 bd8 snare8 bd8 snare8 bd8 snare8
  bd8 snare8 bd8 snare8 bd8 snare8 bd8 snare8
}
second_drum = \drummode{
  bd8 r8 bd8 r8 bd8 r8 bd8 r8
  bd8 r8 bd8 r8 bd8 r8 bd8 r8
}
third_drum = \drummode{
  bd8 r8 bd8 r8 bd8 r8 bd8 r8 
  bd16 r16 bd16 r16 bd8 r8 bd8 r8 bd8 r8
  bd8 r8 bd8 r8 bd8 r8 bd8 r8 
  bd16 r16 bd16 r16 bd8 r8 bd8 r8 bd8 r8
  bd8 r8 bd8 r8 bd8 r8 bd8 r8 
  bd16 r16 bd16 r16 bd8 r8 bd8 r8 bd8 r8
}
forth_drum = \drummode{
  bd8 r8 bd8 r8 bd8 r8 bd8 r8 
  bd16 r16 bd16 r16 bd8 r8 bd8 r8 bd8 r8
  bd8 r8 bd8 r8 bd8 r8 bd8 r8
  bd16 r16 bd16 r16 bd8 r8 bd8 r8 bd8 r8
}

% Musica
\header {
  title = "Sopa de macaco"
  composer = "Jean Abraham Chacón Candanosa"
}
\score {
  <<
    % Melodia
    \new Staff {
      \tempo 4 = 140
      \time 4/4
      \clef treble
      
      \set Staff.midiInstrument = "acoustic guitar (nylon)"
        
      % Melodia principal | Sopa de macaco
      \repeat unfold 1{
        \melodia_main
      }
      
      % Parte 3
      \repeat unfold 3{
        \melodia_main
      }
      
      % Parte 3
      \repeat unfold 1{
        \melodia_main
      }
      
      % Parte 4
      \repeat unfold 1{
        \second_melody
      }
      
      % Parte 5
      \repeat unfold 1{
        \third_melody
      }
    }
    
    
    
    
    % Acompañante de melodia
    \new Staff {
      \set Staff.midiInstrument = "marimba"
      \clef treble
      \repeat unfold 4 { r1 r1 }
      
      % Parte 3
      \repeat unfold 1{
        \first_aditional_melody
      }
      
      % Parte 4
      \repeat unfold 1{
        \second_aditional_melody
      }
      
      % Parte 5
      \repeat unfold 1{
        \third_aditional_melody
      }
    }
     
    
    
    
    
    % Acordes
    % Con coma es una octava pa abajo
    \new Staff {
      \clef bass
      
      \set Staff.midiInstrument = "celesta"
      
      % Melodia principal
      \repeat unfold 1{ r1 r1 }
      
      % Parte 2
      \repeat unfold 3{
        \first_chord
      }
      
      % Parte 3
      \repeat unfold 1{
        \second_chord
      }
      
      % Parte 4
      \repeat unfold 1{
        \third_chord
      }
      
      \repeat unfold 1{
        \forth_chord
      }
    
    }
    
    
    
    
    % Bateria
    \new DrumStaff \drummode {
      
      % Melodia principal
      \repeat unfold 1{ r1 r1 }
      
      % Parte 2
      \repeat unfold 1{
        \inital_durm
      }
      
      \repeat unfold 1{
        \first_drum
      }
      
      \repeat unfold 1{
        \pass_drum
      }
      
      % Parte 3
      \repeat unfold 1{
        \second_drum
      }
      
      % Parte 4
      \repeat unfold 1{
        \third_drum 
      }
      
      % Parte 5
      \repeat unfold 1{
        \forth_drum
      }
    }
  >>
  \layout{}
  \midi{}
}