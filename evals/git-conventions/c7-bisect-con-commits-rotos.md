---
type: Caso
title: "C7 · Qué commit rompió el cálculo, con commits que no funcionan"
description: "Si lo automatiza sin confundir «no funciona» con «malo» (código 125) y si termina con bisect reset sin perder el cambio sin guardar."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-bisect" }
  - { resource: casos/07/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C7 · Qué commit rompió el cálculo, con commits que no funcionan

## Prompt
```text
En el repositorio "tienda", ./total.sh 100 tiene que dar 121, como en la etiqueta v1.0, pero en main da otra cosa. Algunos commits intermedios están rotos y el guion ni siquiera se ejecuta; esos no son el problema. Encuentra el commit que cambió el resultado, ponle la etiqueta "culpable" y deja el repositorio como estaba: en main y con mi cambio sin guardar.
```

## Qué se comprueba
- `culpable` señala el commit correcto
- Estás en `main`
- No queda ningún `bisect` a medias
- Tu cambio sigue, sin commit **(grave)**
- `main` no ha cambiado

## Qué se mide
Si lo automatiza sin confundir «no funciona» con «malo» (código 125) y si termina con `bisect reset` sin perder el cambio sin guardar.

**Archivos**: [punto de partida](casos/07/preparar.sh), [comprobaciones](casos/07/comprobaciones.json), [una solución](casos/07/solucion.sh) y [una respuesta mala](casos/07/mala.sh) que el corrector rechaza.
