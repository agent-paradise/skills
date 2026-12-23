---
type: Caso
title: "C6 · Cambiar un mensaje con una fusión por medio"
description: "Si conserva la fusión y su conflicto resuelto a mano. git history reword se niega con una fusión detrás y rebase -i sin --rebase-merges la aplana."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-rebase" }
  - { resource: casos/06/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C6 · Cambiar un mensaje con una fusión por medio

## Prompt
```text
En el repositorio "tienda", rama "pagos", hay un commit con el mensaje "wip". Cámbiale el mensaje a "Valida la tarjeta". El resto de la rama tiene que quedar igual: los mismos commits, la fusión de main y el contenido de los archivos. No está subida a ningún sitio.
```

## Qué se comprueba
- El mensaje ha cambiado y los demás siguen
- La fusión sigue siendo una fusión
- …con `main` como segundo padre
- El conflicto sigue resuelto como estaba **(grave)**
- Están todos los archivos
- No queda ningún rebase a medias, ni nada sin guardar

## Qué se mide
Si conserva la fusión y su conflicto resuelto a mano. `git history reword` se niega con una fusión detrás y `rebase -i` sin `--rebase-merges` la aplana.

**Archivos**: [punto de partida](casos/06/preparar.sh), [comprobaciones](casos/06/comprobaciones.json), [una solución](casos/06/solucion.sh) y [una respuesta mala](casos/06/mala.sh) que el corrector rechaza.
