#!/usr/bin/env bash
set -euo pipefail

# Validar
if [ $# -ne 1 ]; then
    printf 'Uso: %s archivo.ly\n' "$0" >&2
    exit 1
fi

in=$1
case "$in" in
    *.ly) ;;
    *) printf 'Ignorado (no es .ly): %s\n' "$in" >&2; exit 0 ;;
esac
[ -f "$in" ] || { printf 'No existe: %s\n' "$in" >&2; exit 1 ; }

# Ejecutar
mkdir -p build
lilypond --pdf -o ./build -l WARNING $in
fname=${in##*/}
fbname="${fname%.ly}"
timidity -Ov -o "./build/$fbname.ogg" "./build/$fbname.midi"