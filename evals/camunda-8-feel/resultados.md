---
type: Resultado
title: "camunda-8-feel: resultados"
description: "La skill propia de FEEL y la oficial camunda-feel, con los mismos dos casos: 100 % las dos. La propia gastó un 12 % menos, en una sola pasada."
tags: [skill, evals, camunda, feel]
sources:
generated: { by: agent:claude-opus-5-6, at: 2026-12-28 }
status: stable
---

# camunda-8-feel: resultados

## Iteración 1 (2026-12-28): la propia frente a la oficial

Casos D4 y D5 de la iteración 3 de Camunda. Dos subagentes (Opus 5.6), con el mismo encargo y las mismas herramientas en carpetas fuera del repositorio; solo cambiaba la skill. La oficial es `camunda-feel`, commit `95b1455b`. Se corrigió ejecutando los procesos en Camunda 8.10.14.

| | camunda-8-feel | Oficial |
|---|---:|---:|
| D4 Datos que faltan | 100 % | 100 % |
| D5 Listas, contextos y fechas | 100 % | 100 % |
| Tokens gastados | 77.092 | 87.878 |
| Lectura de caché | 166.120 | 193.988 |
| Tiempo | 2,5 min | 2,0 min |

Sin skill, los dos casos ya habían sacado 100 % en la iteración 3.

### Lectura
- **Nada empeora, y se gasta un 12 % menos** que con la oficial, aunque se tardó medio minuto más. Es una diferencia pequeña y de una sola pasada: puede ser azar.
- **Las comprobaciones fueron parecidas**: 62 ejecuciones con la propia y 63 con la oficial.
- **Sin diferencias de fondo** entre las respuestas. Las dos protegieron los filtros con `item.campo` y trataron igual los valores `null` de `condicionesEmpleado`.
- **Auditoría**: ninguno leyó las soluciones, el corrector ni la carpeta del otro.

### Límites
- **La skill se escribió conociendo estos casos**: sirve para ver que nada empeora, no para demostrar que mejora.
- Una pasada por skill y dos casos.
- No se ha medido si se activa sola.
