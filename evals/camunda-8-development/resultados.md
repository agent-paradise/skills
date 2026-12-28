---
type: Resultado
title: "camunda-8-development: resultados"
description: "La skill propia para elegir entre conector, worker y agente, y la oficial camunda-development, con el mismo caso y puntuadas a ciegas: 12 de 12 las dos."
tags: [skill, evals, camunda, conectores]
sources:
generated: { by: agent:claude-opus-5-6, at: 2026-12-28 }
status: stable
---

# camunda-8-development: resultados

## Iteración 1 (2026-12-28): la propia frente a la oficial

Caso D8 de la iteración 3 de Camunda: elegir cómo integrar cuatro pasos de un proceso y justificarlo. Dos subagentes (Opus 5.6) con el mismo encargo; solo cambiaba la skill. La oficial es `camunda-development`, commit `95b1455b`. Un tercer subagente puntuó los dos textos con la rúbrica del caso, con nombres neutros y en orden sorteado (A = oficial, B = propia).

| | camunda-8-development | Oficial |
|---|---:|---:|
| D8 | 12/12 | 12/12 |
| Tokens gastados | 51.983 | 55.208 |
| Lectura de caché | 129.256 | 99.545 |
| Tiempo | 87 s | 85 s |

El evaluador gastó 26.567 tokens. Sin skill, D8 ya había sacado 12/12 en la iteración 3.

### Lectura
- **Empate en la nota y casi en el gasto**: un 6 % menos, en una sola pasada, no permite afirmar nada.
- **Mejor en la propia, según el evaluador**: quién decide qué, el control del agente (reglas fijas sobre su salida, tope de gasto) y quién mantiene cada pieza.
- **Mejor en la oficial**: limitar qué conectores atiende el runtime propio y más detalle en la idempotencia. El subagente dijo que eso salía de su conocimiento, no de la skill, que no trata el modo híbrido, los trabajos repetidos ni cuándo usar un agente.
- **Auditoría**: ninguno leyó nada fuera de su carpeta.

### Cambios después de medir
Salieron de los comentarios del evaluador y **no están medidos**:
- Limitar los conectores del runtime propio con `CONNECTOR_OUTBOUND_ENABLED` (de la documentación).
- Una rama paralela no aísla un incidente: la instancia sigue abierta.

### Límites
- **La skill se escribió conociendo este caso y su rúbrica**: sirve para ver que nada empeora, no para demostrar que mejora.
- Un solo caso, una pasada y un solo evaluador.
- No se ha medido si se activa sola.
