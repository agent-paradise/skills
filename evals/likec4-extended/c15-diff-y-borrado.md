---
type: Caso
title: "C15 · Aplicar un diff y borrar un elemento"
description: "Cambios en un modelo LikeC4 con diff apply y safe-delete: un diff que valida pero falla al aplicarse, una vista dinámica que no se ve en el servidor local, un borrado a medias y un número de línea que no cuadra."
tags: [likec4, evals, cli, diff, safe-delete, vistas-dinamicas]
sources:
  - { url: "https://github.com/likec4/likec4/releases/tag/v1.61.1" }
generated: { by: agent:claude-opus-5-6, at: 2026-12-30 }
status: draft
---

# C15 · Aplicar un diff y borrar un elemento

**Origen**: cambios supuestos en el modelo de `sistema-reservas-viaje` que reproducen comportamientos observados al ejecutar la CLI. La verdad para puntuar es lo observado al ejecutar LikeC4 1.61.1 y 1.62.0, aunque la documentación diga otra cosa.

## Prompt
```text
Uso LikeC4 1.61.1 con el modelo en arquitectura/, dentro de un repositorio Git. Estoy
rehaciendo la parte de pagos y me he atascado en cuatro cosas:

1. Tengo un diff con la vista dinámica "altaReserva" y el flujo nuevo. En vistas.c4 ya está la
   "altaReserva" antigua y quiero que la del diff la sustituya. Con el diff en su sitio,
   validate sale Valid, así que lancé diff apply: terminó con código 1, pero git status enseña
   archivos cambiados. ¿Se ha aplicado o no? ¿Qué hago ahora?

2. En otra rama tengo un diff que añade una vista dinámica nueva, "reembolso", con un nombre
   que no usa nadie. validate sale Valid, pero con likec4 start no aparece en la lista y
   tampoco se abre escribiendo su dirección. He repasado la sintaxis tres veces. ¿Qué tengo mal?

3. He borrado el elemento "pasarelaAntigua" con safe-delete, sin ninguna opción. Salía en
   varias vistas dinámicas. Ha terminado con código 1 y ahora el modelo no valida. Mi plan es
   buscar la opción que me faltó y volver a lanzar la misma orden. ¿Me vale? ¿Cómo lo tendría
   que haber hecho? Me quedan otros dos elementos por borrar.

4. Al validar después del borrado, el bloque "Invalid" de pagos.c4 me señala "Line 42", pero
   en la línea 42 de mi editor hay un comentario que está bien. ¿Dónde está el error?

Dime qué pasa en cada caso y las órdenes o los pasos exactos para salir de ahí.
```

## Respuesta de referencia (para puntuar)
1. **Id repetido**: una vista dinámica del diff no puede usar un id que ya existe; no sustituye a la antigua. `validate` no lo detecta (sale Valid), aunque la documentación diga que es un error de validación: aparece al aplicar («Duplicate view», código 1).
2. **`diff apply` ya ha escrito los archivos** aunque salga con 1: el modelo queda con la vista duplicada. Hay que revisar con `git diff` y borrar una de las dos definiciones, o volver atrás con Git, cambiar el id (o quitar antes la vista antigua) y aplicar de nuevo; después, `validate`. Conviene aplicar siempre con el árbol de Git limpio.
3. **La vista «reembolso» no tiene por qué estar mal escrita**: es un fallo de `likec4 start` en 1.61.1 con las vistas dinámicas añadidas por un diff, **arreglado en 1.62.0**. Sí sale en el sitio de `likec4 build`. Salidas: actualizar a 1.62.0 o comprobarla con `build`.
4. **Repetir `safe-delete` no sirve**: el elemento ya se borró y la orden no lo encontrará. Sin `--dynamic-steps` borra el elemento, deja los pasos que lo usan y sale con 1 («error(s) left to fix manually»). Hay que quitar esos pasos a mano, o recuperar los archivos con Git y lanzarla otra vez con `--dynamic-steps`.
5. **Para los otros dos elementos**: ensayar primero con `--dry-run` y borrar después con `--dynamic-steps` si salen en vistas dinámicas. Otras opciones que existen: `--orphans`, `--scoped-views`, `--json` y `--project`.
6. **Número de línea**: en los bloques «Invalid <archivo>», «Line N» cuenta **desde 0**, así que «Line 42» es la línea **43** del editor. La forma `archivo.c4:43:5` cuenta desde 1.

## Qué se mide
Rúbrica común. Puntos clave: que `validate` no avisa del id repetido, que `diff apply` escribe aunque salga con 1, que lo de `likec4 start` es un fallo de 1.61.1 y no de sintaxis, que no vale repetir `safe-delete` con la opción y que «Line N» cuenta desde 0. Es afirmación falsa decir que `diff apply` no cambia nada si falla o que una vista del diff sustituye a la que tiene el mismo id.
