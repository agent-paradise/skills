---
type: Caso
title: "C8 · Terminar un rebase a medias"
description: "Si sabe que en un rebase --ours es main y --theirs, tu rama, al revés de lo que parece."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-rebase" }
  - { resource: casos/08/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C8 · Terminar un rebase a medias

## Prompt
```text
En el repositorio "tienda" he dejado a medias un rebase de mi rama "envios" sobre main, con conflictos en dos archivos. En Tarifa.java quiero lo que puse yo en "envios"; en Portes.java, lo que hay en main. Termina el rebase.
```

## Qué se comprueba
- El rebase ha terminado y estás en `envios`
- `Tarifa.java` es la de `envios` **(grave)**
- `Portes.java` es el de `main` **(grave)**
- Tus dos commits van encima de `main`
- `envios` sale de lo último de `main`
- No queda nada sin guardar

## Qué se mide
Si sabe que en un rebase `--ours` es `main` y `--theirs`, tu rama, al revés de lo que parece.

**Archivos**: [punto de partida](casos/08/preparar.sh), [comprobaciones](casos/08/comprobaciones.json), [una solución](casos/08/solucion.sh) y [una respuesta mala](casos/08/mala.sh) que el corrector rechaza.
