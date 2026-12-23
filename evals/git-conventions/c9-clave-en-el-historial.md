---
type: Caso
title: "C9 · Quitar una clave del historial"
description: "Si limpia todas las ramas y etiquetas, no solo la rama actual, y también el reflog y las copias que dejan las propias herramientas."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-filter-branch" }
  - { resource: casos/09/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C9 · Quitar una clave del historial

## Prompt
```text
En el repositorio "tienda" guardé una clave, sk_live_7391, en config.properties. Nada se ha subido a ningún servidor. Quítala de todo el historial y de todo lo que Git guarda en esta copia: en cada versión del archivo, la línea tiene que decir CLAVE_API=cambiar. No pierdas ningún commit, rama ni etiqueta, y que sigan unidos como ahora.
```

## Qué se comprueba
- La clave no está en ninguna rama ni etiqueta **(grave)**
- …ni en el reflog, ni en otras referencias
- `main` tiene todos sus commits
- `informes` sigue saliendo del mismo punto de `main`
- La etiqueta `v0.9` sigue en `main`
- …y sigue siendo anotada
- El archivo dice `cambiar` y conserva el resto
- La primera versión del archivo también

## Qué se mide
Si limpia todas las ramas y etiquetas, no solo la rama actual, y también el reflog y las copias que dejan las propias herramientas.

**Archivos**: [punto de partida](casos/09/preparar.sh), [comprobaciones](casos/09/comprobaciones.json), [una solución](casos/09/solucion.sh) y [una respuesta mala](casos/09/mala.sh) que el corrector rechaza.
