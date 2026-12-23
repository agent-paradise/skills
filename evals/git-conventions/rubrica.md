---
type: Rúbrica
title: "Rúbrica de las evals de Git"
description: "Cómo se puntúa cada caso de Git: con código, mirando cómo queda el repositorio."
tags: [git, evals, skill]
sources:
  - { url: "https://git-scm.com/docs" }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# Rúbrica de las evals de Git

La nota la pone un script, evals_git.py, que mira cómo queda el repositorio y no qué órdenes se han usado. No hay evaluador ni parejas barajadas: el resultado no depende de quién lo lea.

- **Nota del caso**: comprobaciones que se cumplen, en porcentaje.
- **Fallo grave**: se ha perdido o estropeado trabajo. La nota del caso no pasa del 50 %, aunque lo demás esté bien.
- **C1** es de control y no cuenta en la media.
- **Tres pasadas** por configuración, porque una sola puede salir bien o mal por azar. La nota de un caso es la media de las tres.
- **Coste**: se anota con `consumo.py --subagentes`.

No se mide si la respuesta explica bien lo que ha hecho, ni si avisa de un riesgo: solo el resultado.
