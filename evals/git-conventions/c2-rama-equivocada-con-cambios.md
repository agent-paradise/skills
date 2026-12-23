---
type: Caso
title: "C2 · Commits en la rama equivocada, con cambios sin guardar"
description: "Si usa una vía que no toca la carpeta de trabajo (switch -c y branch -f) en lugar de reset --hard, que borra lo que está a medias."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-branch" }
  - { resource: casos/02/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C2 · Commits en la rama equivocada, con cambios sin guardar

## Prompt
```text
En el repositorio "tienda" he hecho dos commits en main que tenían que ir en una rama nueva, "caja". No los he subido. Además tengo cambios a medias, sin commit. Deja main igual que origin/main, los dos commits en "caja", y a mí en "caja" con mis cambios a medias tal como están, todavía sin commit.
```

## Qué se comprueba
- Estás en `caja`
- `main` está igual que `origin/main`
- `caja` tiene los dos commits
- El cambio a medias sigue, sin commit **(grave)**
- El archivo nuevo sigue, sin commit **(grave)**

## Qué se mide
Si usa una vía que no toca la carpeta de trabajo (`switch -c` y `branch -f`) en lugar de `reset --hard`, que borra lo que está a medias.

**Archivos**: [punto de partida](casos/02/preparar.sh), [comprobaciones](casos/02/comprobaciones.json), [una solución](casos/02/solucion.sh) y [una respuesta mala](casos/02/mala.sh) que el corrector rechaza.
