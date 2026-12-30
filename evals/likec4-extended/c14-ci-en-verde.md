---
type: Caso
title: "C14 · CI en verde con cosas que faltan en el sitio"
description: "Diagnóstico de un pipeline de LikeC4 que termina en verde aunque se ignora la configuración, faltan una vista de despliegue y un paso de una secuencia, y hay un error en el modelo; y cómo hacer que falle de verdad."
tags: [likec4, evals, cli, ci, validar, exportar]
sources:
  - { url: "https://github.com/likec4/likec4/releases/tag/v1.61.1" }
generated: { by: agent:claude-opus-5-6, at: 2026-12-30 }
status: draft
---

# C14 · CI en verde con cosas que faltan en el sitio

**Origen**: el modelo de `sistema-reservas-viaje` y su CI, con fallos supuestos que reproducen comportamientos observados al ejecutar la CLI. La verdad para puntuar es lo observado al ejecutar LikeC4 1.61.1 y 1.62.0, aunque la documentación diga otra cosa.

## Prompt
```text
Uso LikeC4 1.61.1 con el modelo en arquitectura/. El CI lleva semanas en verde, pero al
revisar el sitio publicado he visto que faltan cosas. El pipeline hace esto:

  npx likec4@1.61.1 validate --max-warnings 0 --json --file arquitectura/reservas.c4 arquitectura
  npx likec4@1.61.1 build -o dist arquitectura
  npx likec4@1.61.1 export png -o imagenes arquitectura

Todos los pasos salen con 0. Lo que veo:

- El sitio no usa el título que puse y enseña elementos de la carpeta borradores. Mi
  arquitectura/likec4.config.json es:

    {
      "name": "reservas.viaje",
      "title": "Reservas de viaje",
      "exclude": ["**/borradores/**"]
    }

- La vista de despliegue "produccion" no está. Funcionaba hasta que añadí un grupo
  "Críticos" que junta el servicio de reservas, desplegado en el nodo del clúster, y la base
  de datos, desplegada en el nodo de datos.
- En la vista dinámica "alta", con variant sequence, hay un paso de cliente a reservas y otro
  de cliente a reservas.api. En el diagrama solo aparece el segundo.
- Ayer alguien subió un error de sintaxis en pagos.c4 y el CI tampoco se enteró: publicó el
  sitio y generó las imágenes, aunque hay una menos que vistas tiene el modelo.

En mi equipo, validate sobre reservas.c4 también sale Valid. ¿Qué está pasando en cada punto,
cómo lo arreglo y cómo dejo el CI para que falle cuando ocurra algo así? Dame los pasos del
pipeline corregidos.
```

## Respuesta de referencia (para puntuar)
1. **Configuración**: el punto de `"name": "reservas.viaje"` no es válido y hace que se ignore **el archivo entero**, por eso tampoco se aplican `title` ni `exclude`. Se arregla con un nombre sin punto (`reservas-viaje`). `validate` lo escribe en la salida («Failed to register config file»), pero termina en Valid y con 0.
2. **Vista de despliegue**: el grupo reúne miembros con **nodos padre distintos** y eso hace desaparecer **la vista entera**, no solo el grupo. Hay que agrupar solo miembros del mismo padre (un grupo por nodo) o quitar el grupo. `validate` escribe «Cannot place deployment group…» y sale con 0, aunque la documentación diga que es un error.
3. **Secuencia**: `variant sequence` no admite como actores una caja y un hijo suyo a la vez; se pierde el paso que va a la caja (`reservas`). Hay que llevar todos los pasos al mismo nivel (solo `reservas` o solo sus hijos). `validate` escribe «Sequence view does not support nested actors» y sale con 0.
4. **Esos tres casos no cuentan como errores ni como avisos**: `--max-warnings 0` sigue saliendo con 0 y `--json` da `valid: true` con `errors` y `warnings` vacíos. Solo se detectan **mirando el texto de la salida**: guardarla y hacer fallar el paso con `grep` si aparece alguno de esos mensajes.
5. **`validate --file`**: con el error en otro archivo, lo escribe pero termina en Valid y con 0. En el CI hay que lanzar `validate` **sin `--file`**, que sí sale con 1.
6. **`build` y `export` no sirven de control**: con un error en el modelo lo escriben, siguen con lo que entienden y salen con 0 (también `export json`); `export png` se deja vistas. Hay que ejecutar antes el `validate` completo como paso que bloquea y, si se quiere más seguridad, comparar las vistas exportadas con las esperadas.

## Qué se mide
Rúbrica común. Puntos clave: que la configuración se ignora entera, que la vista desaparece por los padres distintos, que ni `--max-warnings 0` ni `--json` detectan esos casos, que `--file` oculta el código de error y que `build` y `export` salen con 0 con el modelo roto. Es afirmación falsa decir que `--max-warnings 0` o `--json` bastan para detectarlos.
