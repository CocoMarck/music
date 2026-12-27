\version "2.24.4"

% ÚLTIMO ASALTO - tema de juego de peleas
% Composición original: Claude (IA de Anthropic), diciembre 2026
% Mi menor, 150 BPM, 80 compases = 2:08, en loop

%% ---------- Intro: la llamada al combate ----------
intro_lead = \fixed c' {
    e4 r8 e8 g4 fis4 | e2. r4 | e4 r8 e8 a4 g4 | fis2 dis2 | }
intro_gtr = \fixed c {
    <e b e'>1 | <e b e'>1 | <c g c'>1 | <b, fis b>1 | }
intro_bajo = \fixed c, {
    e1 | e1 | c1 | b,2 b,8 b,8 b,8 b,8 | }
intro_bat = \drummode {
    <cymc bd>4 r4 toml8 toml r4 | bd4 r4 toml8 toml r4 |
    <cymc bd>4 r4 toml8 toml r4 | bd8 bd toml toml sn16 sn sn sn sn sn sn sn | }

%% ---------- Tema principal: el héroe ----------
tema_lead = \fixed c'' {
    e8 e16 e16 b8 a8 g8 fis8 e4 |
    c8 c16 c16 g8 fis8 e8 d8 c4 |
    d8 d16 d16 a8 g8 fis8 e8 d8 fis8 |
    b,4 dis8 fis8 b4 a8 fis8 |
    e8 e16 e16 b8 a8 g8 a8 b4 |
    c'8 b8 g8 e8 c'4 b8 a8 |
    a8 g8 fis8 d8 a4 b8 c'8 |
    b4. a8 b16 b b b b4 | }
tema_gtr = \fixed c {
    \repeat unfold 2 {
      \repeat unfold 8 { <e b>8 } | \repeat unfold 8 { <c g>8 } |
      \repeat unfold 8 { <d a>8 } | \repeat unfold 8 { <b, fis>8 } | } }
tema_bajo = \fixed c, {
    \repeat unfold 2 {
      e8 e e' e e e e' e | c8 c c' c c c c' c |
      d8 d d' d d d d' d | b,8 b, b b, b, b, b b, | } }
rock = \drummode {
    <bd hh>8 hh <sn hh> hh <bd hh> <bd hh> <sn hh> hh | }
fill = \drummode {
    <bd hh>8 hh <sn hh> hh sn16 sn tommh tommh toml toml bd8 | }
tema_bat = \drummode {
    <cymc bd>8 hh <sn hh> hh <bd hh> <bd hh> <sn hh> hh |
    \rock \rock \fill
    <cymc bd>8 hh <sn hh> hh <bd hh> <bd hh> <sn hh> hh |
    \rock \rock \fill }

%% ---------- Puente: te tienen contra las cuerdas ----------
puente_lead = \fixed c'' {
    a2 g4 e4 | fis1 | g2 e4 c4 | dis2 fis2 | }
puente_gtr = \fixed c {
    <a, e a>1 | <b, fis b>1 | <c g c'>1 | <b, fis b>1 | }
puente_bajo = \fixed c, {
    a,4 r8 a, a,2 | b,4 r8 b, b,2 | c4 r8 c c2 | b,4 r8 b, b,2 | }
puente_bat = \drummode {
    bd4 hh sn hh | bd8 bd hh4 sn hh |
    bd4 hh sn hh | bd8 bd hh4 sn8 sn sn4 | }

%% ---------- Build-up: barra de poder cargando ----------
build_lead = \fixed c'' {
    e4 g4 e4 g4 | fis4 a4 fis4 a4 |
    g8 b g b g b g b | a8 c' a c' a c' a c' |
    \repeat unfold 8 { b8 } | \repeat unfold 8 { b8 } |
    \repeat unfold 16 { b16 } |
    \repeat unfold 8 { dis'16 } r2 | }
build_bajo = \fixed c, {
    e1 | fis1 | g1 | a1 |
    \repeat unfold 8 { b,8 } | \repeat unfold 8 { b,8 } |
    \repeat unfold 16 { b,16 } |
    \repeat unfold 8 { b,16 } r2 | }
build_bat = \drummode {
    \repeat unfold 4 { <bd sn>4 bd <bd sn> bd | }
    \repeat unfold 16 { <bd sn>8 }
    \repeat unfold 16 { sn16 }
    \repeat unfold 8 { sn16 } r2 | }

%% ---------- DROP: ataque especial ----------
drop_lead = \fixed c' {
    e8 r16 e16 r8 e8 g16 fis e8 r8 b,8 |
    e8 r16 e16 r8 e8 bes16 a g8 fis8 e8 |
    f8 r16 f16 r8 f8 a16 g f8 r8 c8 |
    e8 r16 e16 r8 e8 e'8 r8 r4 | }
drop_gtr = \fixed c {
    <e b e'>8 r16 <e b>16 r8 <e b>8 <g d'>16 <fis cis'> <e b>8 r4 |
    <e b e'>8 r16 <e b>16 r8 <e b>8 <bes f'>16 <a e'> <g d'>8 <fis cis'> <e b> |
    <f c' f'>8 r16 <f c'>16 r8 <f c'>8 <a e'>16 <g d'> <f c'>8 r4 |
    <e b e'>8 r16 <e b>16 r8 <e b>8 <e b e'>8 r8 r4 | }
drop_bajo = \fixed c, {
    e8. e16 r8 e8 g16 fis e8 r8 b,,8 |
    e8. e16 r8 e8 bes16 a g8 fis8 e8 |
    f8. f16 r8 f8 a16 g f8 r8 c8 |
    e8. e16 r8 e8 e8 r8 r4 | }
drop_bat = \drummode {
    <cymc bd>8. bd16 r8 hh <bd hc sn>8 hh bd16 bd hho8 |
    bd8. bd16 r8 hh <bd hc sn>8 hh bd16 bd hho8 |
    bd8. bd16 r8 hh <bd hc sn>8 hh bd16 bd hho8 |
    bd8. bd16 r8 hh <bd hc sn>8 r8 sn16 sn toml toml | }

%% ---------- Vuelta: deja la tensión para el loop ----------
vuelta_bat = \drummode {
    \rock \rock \rock \fill
    \rock \rock \rock
    bd8 bd sn16 sn sn sn tommh tommh toml toml sn sn sn sn | }

\header {
    title = "Último Asalto"
    composer = "Claude (IA de Anthropic)" }

\score {
    <<
        \new Staff \with { instrumentName = "Lead" midiInstrument = "lead 2 (sawtooth)" } {
            \tempo 4 = 150
            \time 4/4
            \key e \minor
            \mark "Intro"    \intro_lead \intro_lead
            \mark "Tema"     \tema_lead \tema_lead
            \mark "Puente"   \puente_lead \puente_lead
            \mark "Build-up" \build_lead
            \mark "DROP"     \repeat unfold 4 { \drop_lead }
            \mark "Tema"     \tema_lead \tema_lead
            \mark "Vuelta"   \intro_lead \intro_lead
        }
        \new Staff \with { instrumentName = "Guitarra" midiInstrument = "distorted guitar" } {
            \key e \minor
            \intro_gtr \intro_gtr
            \tema_gtr \tema_gtr
            \puente_gtr \puente_gtr
            R1*8
            \repeat unfold 4 { \drop_gtr }
            \tema_gtr \tema_gtr
            \intro_gtr \intro_gtr
        }
        \new Staff \with { instrumentName = "Bajo" midiInstrument = "synth bass 1" } {
            \clef bass
            \key e \minor
            \intro_bajo \intro_bajo
            \tema_bajo \tema_bajo
            \puente_bajo \puente_bajo
            \build_bajo
            \repeat unfold 4 { \drop_bajo }
            \tema_bajo \tema_bajo
            \intro_bajo \intro_bajo
        }
        \new DrumStaff \with { instrumentName = "Batería" } {
            \intro_bat \intro_bat
            \tema_bat \tema_bat
            \puente_bat \puente_bat
            \build_bat
            \repeat unfold 4 { \drop_bat }
            \tema_bat \tema_bat
            \vuelta_bat
        }
    >>
    \layout{}
    \midi{}
}
