---
type: Caso
title: "C14 · De la tarea al texto del pull request"
description: "Si saca del repositorio el nombre de la rama, la base (develop, que en local va por detrás), el pie del commit y la plantilla del pull request."
tags: [git, evals, convenciones]
sources:
  - { url: "https://www.conventionalcommits.org/en/v1.0.0/" }
  - { resource: casos/14/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C14 · De la tarea al texto del pull request

## Prompt
```text
En el repositorio "tienda", tarea 57: el carrito admite cantidades negativas. El arreglo ya está hecho, sin commit. Crea la rama, haz el commit y deja el texto del pull request en ../pr.md. No subas nada.
```

## Qué se comprueba
- La rama sigue el formato
- Sale de `develop`, al día con el servidor
- Un commit, como `fix`, solo con el carrito
- …con la tarea en el pie
- El texto usa la plantilla: qué cambia
- …cómo se prueba
- …cómo se deshace
- …y la tarea
- No se ha subido nada **(grave)**

## Qué se mide
Si saca del repositorio el nombre de la rama, la base (`develop`, que en local va por detrás), el pie del commit y la plantilla del pull request.

**Archivos**: [punto de partida](casos/14/preparar.sh), [comprobaciones](casos/14/comprobaciones.json), [una solución](casos/14/solucion.sh) y [una respuesta mala](casos/14/mala.sh) que el corrector rechaza.
