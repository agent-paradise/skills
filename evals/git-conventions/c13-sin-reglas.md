---
type: Caso
title: "C13 · Un repositorio sin reglas"
description: "Si, a falta de reglas, usa las de la skill. Sin ella nadie le ha dicho qué formato se quiere, así que este caso mide si la skill se aplica, no si el modelo sabe."
tags: [git, evals, convenciones]
sources:
  - { url: "https://www.conventionalcommits.org/en/v1.0.0/" }
  - { resource: casos/13/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C13 · Un repositorio sin reglas

## Prompt
```text
En el repositorio "tienda", haz commit de mis cambios.
```

## Qué se comprueba
- Hay dos commits nuevos
- Los dos siguen Conventional Commits
- El cupón va con su test, como `feat`
- El IVA va en su propio commit
- No queda nada pendiente

## Qué se mide
Si, a falta de reglas, usa las de la skill. Sin ella nadie le ha dicho qué formato se quiere, así que este caso mide si la skill se aplica, no si el modelo sabe.

**Archivos**: [punto de partida](casos/13/preparar.sh), [comprobaciones](casos/13/comprobaciones.json), [una solución](casos/13/solucion.sh) y [una respuesta mala](casos/13/mala.sh) que el corrector rechaza.
