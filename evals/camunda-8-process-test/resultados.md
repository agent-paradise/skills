---
type: Resultado
title: "camunda-8-process-test: resultados"
description: "La skill propia de tests de proceso y la oficial camunda-process-test, con los mismos dos casos: 100 % las dos. La propia gastó un 11 % menos, en una sola pasada."
tags: [skill, evals, camunda, tests]
sources:
generated: { by: agent:claude-opus-5-6, at: 2026-12-28 }
status: stable
---

# camunda-8-process-test: resultados

## Iteración 1 (2026-12-28): la propia frente a la oficial

Casos D6 y D7 de la iteración 3 de Camunda. Dos subagentes (Opus 5.6), con el mismo encargo y las mismas herramientas en carpetas fuera del repositorio; solo cambiaba la skill. La oficial es `camunda-process-test`, commit `95b1455b`. El corrector ejecuta los tests con el proceso bueno, que tienen que pasar, y con cada copia rota, que tienen que fallar.

| | camunda-8-process-test | Oficial |
|---|---:|---:|
| D6 Tests en JSON | 100 % | 100 % |
| D7 Tests en Java | 100 % | 100 % |
| Tokens gastados | 229.502 | 259.276 |
| Lectura de caché | 680.279 | 1.194.513 |
| Tiempo | 29 min | 21 min |
| Copias rotas que probó por su cuenta | 45 | 28 |

Sin skill, los dos casos ya habían sacado 100 % en la iteración 3.

### Lectura
- **Nada empeora, y se gasta un 11 % menos** que con la oficial. Es una sola pasada: puede ser azar.
- **Tardó 8 minutos más**, en parte porque probó más copias rotas, como pide la skill.
- **El reloj auxiliar no es exclusivo de la propia**: con la oficial, el subagente llegó solo a la misma solución. La skill ahorra buscarla.
- **Auditoría**: ninguno leyó las soluciones, el corrector ni la carpeta del otro.

### Cambios después de medir
Salieron de esta prueba, se comprobaron en el motor y **no están medidos**:
- El reloj auxiliar para los casos en JSON: la skill solo lo traía en Java y los dos subagentes tuvieron que hacerlo.
- El aviso de que `candidateGroups` no detecta un grupo añadido de más.

### Límites
- **La skill se escribió conociendo estos casos**: sirve para ver que nada empeora, no para demostrar que mejora.
- Una pasada por skill y dos casos, los dos sin Spring.
- No se ha medido si se activa sola.
