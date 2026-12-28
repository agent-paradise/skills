---
type: Resultado
title: "camunda-8-bpmn: resultados"
description: "La skill propia de BPMN y la oficial camunda-bpmn, con los mismos tres casos: 100 % las dos. La propia gastó un 19 % menos, en una sola pasada."
tags: [skill, evals, camunda, bpmn]
sources:
generated: { by: agent:claude-opus-5-6, at: 2026-12-28 }
status: stable
---

# camunda-8-bpmn: resultados

## Iteración 1 (2026-12-28): la propia frente a la oficial

Casos D1 a D3 de la iteración 3 de Camunda. Dos subagentes (Opus 5.6), con el mismo encargo y las mismas herramientas en carpetas fuera del repositorio; solo cambiaba la skill. La oficial es `camunda-bpmn`, commit `95b1455b`. Se corrigió ejecutando los diagramas en Camunda 8.10.14.

| | camunda-8-bpmn | Oficial |
|---|---:|---:|
| D1 Proceso sencillo | 100 % | 100 % |
| D2 Error, plazo y compensación | 100 % | 100 % |
| D3 Cambiar un diagrama | 100 % | 100 % |
| Tokens gastados | 108.564 | 134.850 |
| Lectura de caché | 343.373 | 737.186 |
| Tiempo | 4,5 min | 7,2 min |

Sin skill, los tres casos ya habían sacado 100 % en la iteración 3. Su gasto no se puede comparar: se midió con los ocho casos juntos.

### Lectura
- **Nada empeora, y se gasta un 19 % menos** que con la oficial. Con una sola pasada no se sabe cuánto es de la skill y cuánto, azar.
- **D2, fuera de la nota**: tras un error desconocido al cobrar, con la oficial el plazo de 10 minutos acaba anulando la compra; con la propia, la compra sigue parada para soporte (comprobado en Camunda, adelantando el reloj). Esa respuesta explicó también que las dos reglas del enunciado chocan y qué cuesta la solución.
- **La respuesta de la oficial comprobó más cosas**: 21 ejecuciones frente a 17, y migró una instancia en marcha en D3. Parte de su gasto viene de ahí.
- **Auditoría**: ninguno leyó las soluciones, el corrector ni la carpeta del otro.

### Límites
- **La skill se escribió conociendo estos casos**, y su referencia sobre plazos e incidentes sale de lo visto en D2. Sirve para ver que nada empeora, no para demostrar que mejora: eso pide casos nuevos.
- Una pasada por skill y tres casos.
- No se ha medido si se activa sola.
