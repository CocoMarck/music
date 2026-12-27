\version "2.24.4"

% ESCALADO EVOLUTIVO - REMIX DROP
% Original: Jean Abraham Chacón Candanosa
% Remix: Claude (IA de Anthropic), diciembre 2026
% 64 compases a 124 BPM = 2:04, pensado para loop

%% ---------- Melodías (originales) ----------
melodia_a = \fixed c'' {
    c4 r8 d8~ d2 | c1 |
    c4 r8 a,8~ a,2 | f1 | }

melodia_b = \fixed c'' {
    c8 r8 d8 r8 d8 r8 f4 | c1 |
    c8 r8 d8 r8 a,8 r8 c4 | f1 | }

melodia_c = \fixed c'' {
    c8 d8 e8 f8 e8 d8 c4 |
    a,8 c8 d8 e8 d4 c4 |
    c8 d8 e8 g8 f8 e8 d4 |
    c2. r4 | }

melodia_d = \fixed c'' {
    c4 d4 d4 f4 | g4 f4 d2 | d4 f4 c2 |
    r8 d8 f8 g8 f8 d8 g4 | }

melodia_f = \fixed c'' {
    c8 d8 d8 f8 g8 f8 d4 |
    d8 f8 c8 f8 g8 f8 d4 | }

%% ---------- Melodías (remix) ----------
melodia_build = \fixed c'' {
    c4 d4 e4 f4 | c4 d4 e4 g4 |
    c4 d4 e4 f4 | c4 d4 e4 g4 |
    c8 d8 e8 f8 c8 d8 e8 g8 | c8 d8 e8 f8 c8 d8 e8 g8 |
    \repeat unfold 8 { g8 } |
    \repeat unfold 12 { g16 } r4 | }

melodia_drop = \fixed c'' {
    c8 c16 d16 r8 e16 f16 r8 e8 d8 c8 |
    a,8 a,16 c16 r8 d16 e16 r8 d8 c4 |
    c8 c16 d16 r8 e16 g16 r8 f8 e8 d8 |
    c4 r8 g,8 c8 r8 r4 | }

%% ---------- Bajo ----------
bajo_a = \fixed c {
    c4 r8 c8~ c2 | c4 r8 c8~ c2 |
    a,4 r8 a,8~ a,2 | f,4 r8 f,8~ f,2 | }

bajo_b = \fixed c {
    c8 r8 c8 r8 g,8 r8 g,8 r8 | c8 r8 c8 c8 r8 c8 g,8 r8 |
    c8 r8 c8 r8 f,8 r8 f,8 r8 | f,8 r8 f,8 f,8 r8 f,8 g,8 r8 | }

bajo_d = \fixed c {
    c4 r4 f4 g4 | g4 r4 f4 r4 | f4 r4 c4 r4 | g,4 r4 g,8 g,8 g,4 | }

bajo_f = \fixed c {
    c8 c'8 c8 c'8 g,8 g8 c8 c'8 |
    f,8 f8 f,8 f8 g,8 g8 c8 c'8 | }

bajo_build = \fixed c {
    c1 | a,1 | f,1 | g,1 |
    \repeat unfold 8 { c8 } | \repeat unfold 8 { a,8 } |
    \repeat unfold 8 { f,8 } |
    \repeat unfold 12 { g,16 } r4 | }

% Bajo a contratiempo (efecto "bombeo")
bajo_drop = \fixed c {
    r8 c8 r8 c8 r8 c8 r16 c16 c'8 |
    r8 a,8 r8 a,8 r8 a,8 r16 a,16 a8 |
    r8 f,8 r8 f,8 r8 g,8 r16 g,16 g8 |
    r8 c8 r8 c8 c8 r8 g,16 g,16 b,8 | }

%% ---------- Acordes (pad) ----------
pad_coro = \fixed c' {
    <c e g>2 <b, d g>4 <c e g>4 |
    <c f a>2 <b, d g>4 <c e g>4 | }

pad_drop = \fixed c' {
    r8 <c e g>8 r8 <c e g>8 r8 <c e g>8 r8 <c e g>8 |
    r8 <c e a>8 r8 <c e a>8 r8 <c e a>8 r8 <c e a>8 |
    r8 <c f a>8 r8 <c f a>8 r8 <b, d g>8 r8 <b, d g>8 |
    r8 <c e g>8 r8 <c e g>8 <c e g>8 r8 r4 | }

%% ---------- Batería ----------
drum_intro = \drummode {
    <cymc bd>8 hh <bd hh> hh <bd hh> hh <bd hh> hh |
    <bd hh>8 hh <bd hh> hh <bd hh> hh <bd hh> hho |
    <bd hh>8 hh <bd hh> hh <bd hh> hh <bd hh> hh |
    <bd hh>8 hh <bd hh> hh <bd hh> hh sn16 sn sn sn | }

drum_verso = \drummode {
    <bd hh>8 hh16 hh <sn hh>8 <bd hh> hh16 hh bd8 <sn hh> hho |
    <bd hh>8 hh16 hh <sn hh>8 <bd hh> hh16 hh bd8 <sn hh> hho |
    <bd hh>8 hh16 hh <sn hh>8 <bd hh> hh16 hh bd8 <sn hh> hho |
    <bd hh>8 bd <sn hh> <bd hh> sn16 sn tommh tommh toml toml bd8 | }

drum_coro = \drummode {
    <cymc bd>8 hho <bd hc sn> hho bd hho <bd hc sn> hho |
    bd16 hh hho hh <bd hc sn> hh hho hh bd hh hho hh <bd hc sn> hh hho bd | }

drum_build = \drummode {
    <bd sn>4 bd <bd sn> bd | <bd sn>4 bd <bd sn> bd |
    <bd sn>4 bd <bd sn> bd | <bd sn>4 bd <bd sn> bd |
    \repeat unfold 8 { <bd sn>8 } | \repeat unfold 8 { <bd sn>8 } |
    \repeat unfold 16 { sn16 } |
    \repeat unfold 24 { sn32 } r4 | }

drum_drop = \drummode {
    <cymc bd>8 hho16 hh <bd hc sn>8 hho16 hh bd8 hho16 bd <bd hc sn>8 hho16 hh |
    bd8 hho16 hh <bd hc sn>8 hho16 hh bd8 hho16 bd <bd hc sn>8 hho16 sn |
    bd8 hho16 hh <bd hc sn>8 hho16 hh bd8 hho16 bd <bd hc sn>8 hho16 hh |
    bd8 hho16 hh <bd hc sn>8 hho16 hh <bd sn>8 r8 sn16 sn toml toml | }

drum_salida = \drummode {
    <cymc bd>8 hh sn <bd hh> hh bd sn hh |
    <bd hh>8 hh sn <bd hh> hh bd sn hho |
    <bd hh>8 hh sn <bd hh> hh bd sn hh |
    <bd hh>8 hh sn <bd hh> hh bd sn hho |
    <bd hh>8 hh <bd hh> hh <bd hh> hh <bd hh> hh |
    <bd hh>8 hh <bd hh> hh <bd hh> hh <bd hh> hh |
    <bd hh>8 hh <bd hh> hh <bd hh> hh <bd hh> hh |
    bd8 bd sn16 sn sn sn tommh tommh toml toml sn sn sn sn | }

%% ---------- Partitura ----------
\header {
    title = "Escalado evolutivo (Remix Drop)"
    composer = "Jean Abraham Chacón Candanosa"
    arranger = "Remix: Claude (IA de Anthropic)" }

\score {
    <<
        \new Staff \with {
            instrumentName = "Melodía"
            midiInstrument = "synthbrass 1"
        } {
            \tempo 4 = 124
            \time 4/4
            \mark "Intro"    \repeat unfold 2 { \melodia_a }
            \mark "Verso"    \repeat unfold 2 { \melodia_b }
            \mark "Puente"   \repeat unfold 2 { \melodia_d }
            \mark "Coro"     \repeat unfold 4 { \melodia_f }
            \mark "Build-up" \melodia_build
            \mark "DROP"     \repeat unfold 2 { \melodia_drop }
                             \repeat unfold 2 { \melodia_c }
            \mark "Salida"   \repeat unfold 2 { \melodia_a }
        }
        \new Staff \with {
            instrumentName = "Acordes"
            midiInstrument = "lead 2 (sawtooth)"
        } {
            R1*24
            \repeat unfold 4 { \pad_coro }
            R1*8
            \repeat unfold 4 { \pad_drop }
            R1*8
        }
        \new Staff \with {
            instrumentName = "Bajo"
            midiInstrument = "slap bass 1"
        } {
            \clef bass
            R1*4 \bajo_a
            \repeat unfold 2 { \bajo_b }
            \repeat unfold 2 { \bajo_d }
            \repeat unfold 4 { \bajo_f }
            \bajo_build
            \repeat unfold 4 { \bajo_drop }
            \repeat unfold 2 { \bajo_a }
        }
        \new DrumStaff \with {
            instrumentName = "Batería"
        } {
            \repeat unfold 2 { \drum_intro }
            \repeat unfold 2 { \drum_verso }
            \repeat unfold 2 { \drum_verso }
            \repeat unfold 4 { \drum_coro }
            \drum_build
            \repeat unfold 4 { \drum_drop }
            \drum_salida
        }
    >>
    \layout{}
    \midi{}
}
