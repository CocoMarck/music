---
name: lilypond
description: Usar solo cuando se escribe, edita, revisa, compila, o se hace debugging LilyPond (.ly, .ily) deben estar en el repo.
---
# LilyPond

## Workflow del repo
- Dependencias: Detectar que se tengan los [requirements](../../../requirements.txt). En distros gnu/linux, se debería poder hacer con el gestor de paquetes. En $MsWindows >= 10$, probablemente con `winget` o `choco`. Si no tiene las dependencias, pedirle al usuario que las instale.

- Probar o compilar: Hacerlo con [compile.sh](../../../compile.sh).

- Recordar si no tiene `codium` o `vscode`, que para poder trabajar adecuadamente, se recomienda usarlos.

- Reproducir/Abrir lo compilado [play-all-build-files](../../commands/play-all-build-files.md)

- Referencia: Documentos oficiales LilyPond; atajo local [lilypond.md](../../../docs/lilypond.md)

- Créditos: Escribe que fue generado por nombre de modelo/agente AI, y con comentario en `archivo.ly`, el prompt resumido.

- Creación de nuevas canciones: Nunca te bases en otras canciones para hacer una nueva. Al menos que se te pida eso explícitamente.

#### Para naming de `archivos.ly`
Mantener prefijo `ai-`. Usa `lower-kebab-case`.

Ejemplo: `ai-anything.ly`.

## Notas fuera del pentagrama (legibilidad)
- Al menos una nota o acorde (de un conjunto de acordes, o de las notas de una melodía) debe quedar dentro de alguna de las 5 líneas del pentagrama.
- Si el registro lo exige, cambiar la clave del pentagrama.
- Recordar: cambiar clef no transpone audio, para transponer usar calve octavada.
- Excepciones: armónicos, pasos rápidos y extremos de registro puede salir; no aplica a `DrumStaff`,

## Silencios en varias pistas (obligatorio)
- Toda voz/pista tacet debe llevar silencios explícitos por toda su duración.
- Por defecto, partes siempre visibles: preferir silencios visibles de compás completo.
- Antes de cerrar, verificar que cada voz/pista cubra la misma duración total.

Rationale (teoría/notación): en notación, las partes tacet se escriben con silencios para preservar métrica y legibilidad; en LilyPond, duraciones faltantes desalinean voces simultáneas y ocultar pentagramas vacíos pierde la vista global.