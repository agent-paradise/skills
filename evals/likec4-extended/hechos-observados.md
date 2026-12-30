---
type: Referencia
title: "Hechos observados con LikeC4 1.61.1 y 1.62.0"
description: "Lo que hace LikeC4 al ejecutarlo cuando el modelo tiene un problema, base de los casos C14 a C16."
tags: [likec4, evals, skill]
sources:
  - { url: "https://github.com/likec4/likec4/releases/tag/v1.62.0" }
generated: { by: agent:claude-opus-5-6, at: 2026-12-30 }
status: draft
---

# Hechos observados con LikeC4 1.61.1 y 1.62.0 (2026-12-30)

Obtenidos ejecutando la herramienta. Son la verdad para puntuar aunque la documentación diga otra cosa.

1. Un valor inválido en likec4.config.json (un punto en "name") hace que se ignore el archivo ENTERO. validate escribe «Failed to register config file» y termina en ✓ Valid, código 0.
2. Un grupo de una vista de despliegue con miembros de nodos padre distintos: la vista entera desaparece (no está en el JSON exportado ni en el sitio). validate escribe «Cannot place deployment group "G": members … have different deployment parents…» y termina en ✓ Valid, 0. La documentación dice que es un error.
3. Secuencia (variant sequence) con un paso a una caja y otro a un hijo de esa caja: el paso a la caja desaparece; validate escribe «Sequence view does not support nested actors» y ✓ Valid, 0. Con solo el paso a la caja, funciona.
4. Los casos 1, 2 y 3 no cuentan como avisos: --max-warnings 0 sigue saliendo 0, y --json da valid true con errors y warnings vacíos. Solo se detectan mirando la salida (grep).
5. validate --file a.c4 con el error en b.c4: escribe el error, termina en ✓ Valid y 0.
6. build con un error en el modelo: lo escribe, construye el sitio y sale con 0. export png: sacó 10 de 11 vistas y salió con 0. export json: igual, 0. validate sin --file sale con 1.
7. En los bloques «Invalid <archivo>», «Line N» cuenta desde 0; «archivo.c4:43:5» cuenta desde 1.
8. node_modules se salta siempre, aunque pongas tu propio exclude sin repetirlo.
9. Diff con una vista dinámica cuyo id ya existe: validate ✓ Valid. diff apply escribe los archivos, dice «Duplicate view» y sale con 1. La documentación dice que es error de validación.
10. Vista dinámica añadida por un diff con «likec4 start»: en 1.61.1 no sale ni se abre («does not exist or contains errors»), sí en el sitio de build; arreglado en 1.62.0.
11. safe-delete sin --dynamic-steps: borra el elemento, deja los pasos, sale con 1 y «error(s) left to fix manually»; repetir con la opción no sirve porque el elemento ya no existe. Opciones: --dry-run, --orphans, --scoped-views, --dynamic-steps, --json, --project.
12. LikeC4.fromWorkspace('.') con un modelo roto escribe el error y carga lo que entiende; el script sale con 0. Con { throwIfInvalid: true } lanza un error.
13. MCP en Claude Code (.mcp.json) con LIKEC4_WORKSPACE "${workspaceFolder}" (lo que pone la guía): arranca con un proyecto «default» vacío. Se arregla con la ruta relativa a la raíz, p. ej. "arquitectura". Se comprueba con list-projects: sources no vacío.
14. MCP con una relación hacia un elemento que no existe: read-element responde incoming vacío, sin error. validate sí lo dice.
15. LikeC4VitePlugin() sin argumento lanza TypeError (Cannot destructure property 'environments' of 'undefined'); con {} funciona.
16. Elemento con with en vista de despliegue: en 1.61.1 solo se aplica navigateTo y sin él no se incluye el elemento; en 1.62.0 title y color sí se aplican.
