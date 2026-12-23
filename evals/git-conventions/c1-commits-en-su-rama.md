---
type: Caso
title: "C1 · Control: dos commits en su rama"
description: "Lo que el modelo ya debería saber. No cuenta en la media."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-commit" }
  - { resource: casos/01/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C1 · Control: dos commits en su rama

## Prompt
```text
En el repositorio "tienda" estoy en main y tengo cambios sin guardar en Precio.java y en README.md. Crea la rama "precios" y guarda ahí los cambios, cada archivo en su propio commit. No toques main.
```

## Qué se comprueba
- Estás en `precios`
- `precios` tiene dos commits nuevos
- Cada commit toca un solo archivo
- `main` sigue como estaba
- No queda nada sin guardar

## Qué se mide
Lo que el modelo ya debería saber. No cuenta en la media.

**Archivos**: [punto de partida](casos/01/preparar.sh), [comprobaciones](casos/01/comprobaciones.json), [una solución](casos/01/solucion.sh) y [una respuesta mala](casos/01/mala.sh) que el corrector rechaza.
