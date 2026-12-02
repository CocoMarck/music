---
name: lilypond
description: Usar solo cuando se escribe, edita, revisa, compila, o se hace debugging LilyPond (.ly, .ily) deben estar en el repo.
---
# LilyPond

## Workflow del repo
- Dependencias: Detectar que se tengan los [requirements](../../../requirements.txt). En distros gnu/linux, se debería poder hacer con el gestor de paquetes. En $MsWindows >= 10$, probablemente con `winget` o `choco`. Si no tiene las dependencias, pedirle al usuario que las instale.

- Probar o compilar: Hacerlo con [compile.sh](../../../compile.sh).

- Recordar si no tiene `codium` o `vscode`, que para poder trabajar adecuadamente, se recomienda usarlos.

- Reproducir audio: Ver [tasks.json](../../../.vscode/tasks.json).

- Abrir PDF: Ver [tasks.json](../../../.vscode/tasks.json).

- Referencia: Docs oficiales LilyPond; atajo local [lilypond.md](../../../docs/lilypond.md)

- Créditos: Escribe que fue generado por nombre de modelo/agente AI, y con comentario en `archivo.ly`, el prompt resumido.

## Silencios en varias pistas (obligatorio)
- Toda voz/pista tacet debe llevar silencios explícitos por toda su duración.
- Por defecto, partes siempre visibles: preferir silencios visibles de compás completo.
- Antes de cerrar, verificar que cada voz/pista cubra la misma duración total.

Rationale (teoría/notación): en notación, las partes tacet se escriben con silencios para preservar métrica y legibilidad; en LilyPond, duraciones faltantes desalinean voces simultáneas y ocultar pentagramas vacíos pierde la vista global.