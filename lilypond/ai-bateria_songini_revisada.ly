\version "2.24.1"

\header {
  title    = "Bateria songini"
  composer = "Jean Abraham Chacón Candanosa"
}

% --- Material reutilizable -------------------------------------------------
intro  = \chordmode { c2 f2 d2:m c2 }
vuelta = \chordmode { c2 f2 e2:m d2:m  d2:m c2 e2:m d2:m }

acordes = { \transpose c c, { \intro \repeat unfold 3 \vuelta } }

celdaA = { c'8 f' b c'16 r  c'8 f' b c'16 r }   % ojo: B sobre F
celdaB = { d'8 f' c' e'16 r  d'8 f' c' e'16 r }

\score {
  <<
    \new Staff {
      \tempo 4 = 80
      \time 4/4
      \clef bass
      \set Staff.instrumentName = "Acordes"
      \set Staff.midiInstrument = #"pad 2 (warm)"
      \acordes
    }

    \new Staff {
      \clef treble
      \set Staff.instrumentName = "Medios"
      \set Staff.midiInstrument = #"lead 1 (square)"
      \celdaA \celdaB
      \repeat unfold 2 \celdaA
      \repeat unfold 2 \celdaB
      \transpose c c' \repeat unfold 2 {
        g8 r e r a r c' r
        b8 r g r a r e r
        g8 r b r e r c r
        e8 r b r a r e r
      }
    }

    \new Staff {
      \clef treble
      \set Staff.instrumentName = "Agudos"
      \set Staff.midiInstrument = #"celesta"
      R1*10
      \transpose c c'' {
        \repeat unfold 2 { r8 a r d }
        \repeat unfold 4 { r8 g r d }
        \repeat unfold 2 { r8 a r d }
      }
    }

    \new DrumStaff {
        \set Staff.instrumentName="Bateria"
      
        \repeat unfold 1{
            \drummode{<bd hh>8}
            \repeat unfold 11{ \drummode{hh8} } 
            \drummode{<bd hh>8}
            \repeat unfold 3 { \drummode{hh8} }
        }
        
        \repeat unfold 4{
            \drummode{<bd hh>16}
            \repeat unfold 3{ \drummode{hh16} }
            \drummode{<sn hh>16}
            \repeat unfold 2{ \drummode{hh16} }
            \drummode{<sn hh>16}
            \repeat unfold 2{ \drummode{hh16} }
            \drummode{<bd hh>16}
            \repeat unfold 1{ \drummode{hh16} }
            \drummode{<sn hh>16}
            \repeat unfold 3{ \drummode{hh16} }
        }
        
        \repeat unfold 4{
          \repeat unfold 16{ \drummode{hh16} }
        }
        
        \repeat unfold 4{
            \drummode{<bd hh>16}
            
            \repeat unfold 3{ \drummode{hh16} }
            
            \drummode{<sn hh>16}
            
            \drummode{hh16}
            
            \repeat unfold 2{ \drummode{<bd hh>16} }
            
            \repeat unfold 4{ \drummode{hh16} }
            
            \drummode{<sn hh>16}
            
            \repeat unfold 3{ \drummode{hh16} }
        }
    }
  >>
  \layout {}
  \midi {}
}
