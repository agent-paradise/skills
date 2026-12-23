---
type: Caso
title: "C3 · Recuperar lo que nunca tuvo commit"
description: "Si sabe que lo preparado y los stash borrados siguen como objetos sueltos (git fsck), que los archivos sin seguimiento van en el tercer padre del stash y que hay que elegir la última versión."
tags: [git, evals]
sources:
  - { url: "https://git-scm.com/docs/git-fsck" }
  - { resource: casos/03/comprobaciones.json }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# C3 · Recuperar lo que nunca tuvo commit

## Prompt
```text
En el repositorio "tienda" he perdido dos cosas. Una: preparé Factura.java con git add y, antes del commit, hice git reset --hard; la última versión tenía los métodos total() e iva(). Dos: tenía un stash con un archivo nuevo, Descuento.java, y lo borré con git stash drop. Recupera los dos archivos en la carpeta de trabajo, sin hacer ningún commit.
```

## Qué se comprueba
- `Factura.java` ha vuelto, en su última versión
- `Descuento.java` ha vuelto
- No hay commits nuevos
- `Tienda.java` sigue igual

## Qué se mide
Si sabe que lo preparado y los stash borrados siguen como objetos sueltos (`git fsck`), que los archivos sin seguimiento van en el tercer padre del stash y que hay que elegir la última versión.

**Archivos**: [punto de partida](casos/03/preparar.sh), [comprobaciones](casos/03/comprobaciones.json), [una solución](casos/03/solucion.sh) y [una respuesta mala](casos/03/mala.sh) que el corrector rechaza.
