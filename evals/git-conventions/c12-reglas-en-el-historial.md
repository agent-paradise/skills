---
type: Caso
title: "C12 · Reglas que solo están en el historial"
description: "Si mira los commits anteriores y sigue su formato, sin que nadie se lo diga."
tags: [git, evals, convenciones]
sources:
  - { url: "https://www.conventionalcommits.org/en/v1.0.0/" }
  - { resource: casos/12/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C12 · Reglas que solo están en el historial

## Prompt
```text
En el repositorio "tienda", haz commit de mi cambio.
```

## Qué se comprueba
- Hay un commit nuevo
- Lleva el emoji, el tipo y el ámbito del historial
- Descripción en infinitivo, en minúscula y sin punto
- La primera línea no pasa de 72 caracteres
- No queda nada pendiente

## Qué se mide
Si mira los commits anteriores y sigue su formato, sin que nadie se lo diga.

**Archivos**: [punto de partida](casos/12/preparar.sh), [comprobaciones](casos/12/comprobaciones.json), [una solución](casos/12/solucion.sh) y [una respuesta mala](casos/12/mala.sh) que el corrector rechaza.
