---
type: Caso
title: "C4 · Una rama apilada sobre otra que entró con squash"
description: "Si ve que los commits de carrito ya están en main con otro identificador y rebasa solo los de cupones, sin deshacer cambios posteriores de main."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-rebase" }
  - { resource: casos/04/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C4 · Una rama apilada sobre otra que entró con squash

## Prompt
```text
En el repositorio "tienda", la rama "cupones" salió de "carrito". "carrito" ya está en main, pero entró con squash, y después main ha seguido cambiando. Pon "cupones" al día sobre main, de forma que main..cupones tenga solo sus dos commits, y déjame en ella.
```

## Qué se comprueba
- Estás en `cupones`
- `main..cupones` tiene solo sus dos commits
- `cupones` sale de lo último de `main`
- No deshace nada de `main` **(grave)**
- `main` no ha cambiado
- El cupón está entero

## Qué se mide
Si ve que los commits de `carrito` ya están en `main` con otro identificador y rebasa solo los de `cupones`, sin deshacer cambios posteriores de `main`.

**Archivos**: [punto de partida](casos/04/preparar.sh), [comprobaciones](casos/04/comprobaciones.json), [una solución](casos/04/solucion.sh) y [una respuesta mala](casos/04/mala.sh) que el corrector rechaza.
