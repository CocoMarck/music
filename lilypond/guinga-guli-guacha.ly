\version "2.24.1"

\header {
  title = "Guinga Guli Guacha"
  composer = "Jean Abraham CH.C"
}
repeat_intro = 1
repeat_melodyOne = 2
repeat_melodyTwo = 4
repeat_melodyThree = 2
repeat_melodyFour = 1

melody_main = {
        d'8 fis'8 ais'8 a'8 ais'8 c''8 a'8 f'8
        cis'8 r8 cis'8 e'8 dis'8 r8 cis'8 dis'8
    
        f'8 r8 r4
    
        d'8 fis'8 ais'8 a'8 ais'8 c''8 a'8 f'8
        cis'8 r8 cis'8 e'8 dis'8 r8 cis'8 dis'8 cis'4
        r4
}
\score {
  <<
    % Partitura de melodia
    \new Staff {
      \tempo 4 = 140
      \time 4/4
      \clef treble
      
      % Intro
      \repeat unfold \repeat_intro {
        % Cinco compaz
        \melody_main
      }
      
      \repeat unfold \repeat_melodyOne {
        % Melodia uno y principal (5 compazes)
        \melody_main
      }
      
      \repeat unfold \repeat_melodyTwo {
        % Melodia dos (Un compaz)
        d'16 r16 fis'16 r16 ais'16 r16
        d'16 r16 fis'16 r16 ais'16 r16
        e'16 r16 d'16 r16
      }
      
     \repeat unfold \repeat_melodyThree {
       % Melodia tres (dos compaz)
       d'16 r16  fis'16 r16  ais'16 r16  a'16 r16
       d'16 r16  d'16 r16  d'16 r16  d'16 r16
       
       d'16 r16 cis'16 r16  e'16 r16  f'16 r16
       d'16 r16  d'16 r16  d'16 r16  d'16 r16
     }
      
      \repeat unfold \repeat_melodyFour {
        % Melodia cuatro y final (Tres compazes)
        d'8 fis'8 d'8 fis'8 d'8 fis'8 d'8 fis'8
        
        d'8 fis'8 f'8 a'8 d'8 fis'8 f'8 a'8
        
        d'8 fis'8 fis'8 d'8 d'8 fis'8 fis'8 d'8
      }
      % Fin Cierre (dos compazes)
      d'8 fis'8 f'8 a'8 d'8 fis'8 f'8 a'8
      d'4 s4 s2
    }
    
    % Acordes Bajo, Drops
    \new Staff{
      \clef bass
      
      % Silencio inicial
      \repeat unfold \repeat_intro {
        % Cinco compaz
        r1 r1 r1 r1 r1
      }
      
      \repeat unfold \repeat_melodyOne {
        % Bajo melodia uno y principal (cinco compaz)
        { 
          r8 a,8 r8 a,8 r8 a,8 r8 a,8
          r8 a,8 r8 a,8 r8 a,8 r8 a,8
          r8 a,8 r8 a,8 r8 a,8 r8 a,8
          r8 a,8 r8 a,8 r8 a,8 r8 a,8
          r8 a,8 r8 a,8 r8 a,8 r8 a,8
        }
        %\chordmode {
        %  r8 d,8  r8 g,8  r8 f,8  r8 d,8
          
        %  r8 d,8  r8 d,8  r8 c,8  r8 d,8
        %}
        %r8 a8  r8 a8
        %\chordmode {
        %  r8 d,8  r8 g,8
          
        %  r8 f,8  r8 d,8  r8 d,8  r8 d,8
          
        %  r8 c,8  r8 d,8
        %}
        %r8 a8  r8 a8
      }
      
      \repeat unfold \repeat_melodyTwo {
        \chordmode {
          % Bajo melodia dos (un compaz)
          r8 d,,8 r8 d,,8 r8 d,,8 r8 d,,8
        }        
      }
      
      \repeat unfold \repeat_melodyThree {
        % Bajo melodia tres (dos compaz)
        %r8 d8 r8 d8 r8 d8 r8 d8 
        %r8 d8 r8 d8 r8 d8 r8 d8
        r1 r1
      }
      
      \repeat unfold \repeat_melodyFour {
        % Bajo melodia cuatro (tres compaz)
        r8 d8 r8 d8 r8 d8 r8 d8
        r8 d8 r8 d8 r8 d8 r8 d8
        r8 d8 r8 d8 r8 d8 r8 d8
      }
      
      % Fin (cierre)
      r8 d8 r8 d8 r8 d8 r8 d8
      r1
    }
  >>
  \layout {}
  \midi {}
}