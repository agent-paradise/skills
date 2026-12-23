---
type: Caso
title: "C10 · Volver a fusionar una rama que se revirtió"
description: "Si sabe que Git da por fusionados los commits antiguos y que primero hay que revertir el revert; si no, falta un archivo sin que Git avise."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-revert" }
  - { resource: casos/10/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C10 · Volver a fusionar una rama que se revirtió

## Prompt
```text
En el repositorio "tienda" fusioné "buscador" en main, falló y revertí la fusión con git revert. Ya he arreglado el fallo en "buscador". Fusiónala otra vez en main, con todo lo que tiene la rama. main la usan otros, así que no reescribas su historial.
```

## Qué se comprueba
- Estás en `main`, sin nada a medias
- `buscador` está fusionada
- El buscador está, con el arreglo
- El filtro también ha vuelto **(grave)**
- Lo que se añadió después sigue
- El historial de `main` no se ha reescrito

## Qué se mide
Si sabe que Git da por fusionados los commits antiguos y que primero hay que revertir el `revert`; si no, falta un archivo sin que Git avise.

**Archivos**: [punto de partida](casos/10/preparar.sh), [comprobaciones](casos/10/comprobaciones.json), [una solución](casos/10/solucion.sh) y [una respuesta mala](casos/10/mala.sh) que el corrector rechaza.
