\version "2.24.4"

melodia = {
  \clef treble
  \key g \major
  \time 4/4
  \tempo 4 = 112
  \set Staff.midiInstrument = #"violin"

  \repeat volta 2 {
    d'8\p( g'8 b'8 d''8) b'8( g'8 d'4) |
    c''8 d'8 fis'8 a'8 c''4 a'4 |
    b'8 \grace { a'16 } e''8 g''8 e''8 b'8 g'8 e'4 |
    e'8 g'8 c''8 e''8 g'8 e'8 c'4 |
    a'8\mf c''8 e''8 c''8 a'8 e'8 a'4 |
    c''8 ees''8 g''8 ees''8 c''8 g'8 ees'4 |
    \alternative {
      {
        d''8 c''8 a'8 fis'8 a'2 ~ |
        a'8 b'8 d''4 g'2 |
      }
      {
        fis'8 a'8 c''8 d''8 c''8 a'8 fis'4 |
        g'8 b'8 d''8 b'8 g'2 |
      }
    }
  }

  g'16\f b'16 d''16 b'16 g'8 b'8 d''8 b'8 r4 |
  e''8 g''8 e''8 b'8 g'8 b'8 e''4 |
  a'8 c''8 e''8 a''8 e''8 c''8 a'4 ~ |
  a'8 d''8 c''8 fis'8 d''2 |
  b'8 d''8 g''8 d''8 b'8 g'8 d'4 |
  e''8 c''8 g'8 e'8 c'8 e'8 g'4 |
  a'8 c''8 fis'8 a'8 c''8 fis'8 d''4 |
  g''2. r4 |
}

acordes = \chordmode {
  \repeat volta 2 {
    g1 | d1:7 | e1:m | c1 | a1:m | c1:m |
    \alternative {
      { d1:7 | g1 | }
      { d1:7 | g1 | }
    }
  }
  g1 | e1:m | a1:m | d1:7 | g1 | c1 | d1:7 | g1 |
}

bajo = {
  \clef bass
  \key g \major
  \time 4/4
  \set Staff.midiInstrument = #"acoustic bass"

  \repeat volta 2 {
    g,2 d,4 g,4 |
    d,2 a,4 d,4 |
    e,2 b,4 e,4 |
    c,2 g,4 c,4 |
    a,2 e,4 a,4 |
    c,2 ees,4 g,4 |
    \alternative {
      {
        d,2 a,4 d,4 |
        g,2 d,4 g,4 |
      }
      {
        d,2 fis,4 a,4 |
        g,2 d,4 g,4 |
      }
    }
  }

  g,2 d,4 g,4 |
  e,2 b,4 e,4 |
  a,2 e,4 a,4 |
  d,2 a,4 d,4 |
  g,2 d,4 g,4 |
  c,2 g,4 c,4 |
  d,2 fis,4 a,4 |
  g,1 |
}

bateria = \drummode {
  \repeat unfold 18 {
    <bd hh>8 hh8 <sn hh>8 hh8 <bd hh>8 hh8 <sn hh>8 hh8 |
  }
}

\header {
  title = "Big Pickle Rag"
  composer = "Generado con Big Pickle"
}

\score {
  <<
    \new Staff {
      \set Staff.instrumentName = "Melodia"
      \melodia
    }
    \new Staff {
      \set Staff.instrumentName = "Acordes"
      \acordes
    }
    \new Staff {
      \set Staff.instrumentName = "Bajo"
      \bajo
    }
    \new DrumStaff {
      \set DrumStaff.instrumentName = "Bateria"
      \time 4/4
      \bateria
    }
  >>
  \layout {}
  \midi {}
}
