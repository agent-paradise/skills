---
type: Plan
title: "Plan para medir las cuatro skills oficiales de Camunda ejecutando las respuestas"
description: "Ocho casos de BPMN, FEEL, tests de proceso y elección de integración para medir camunda-bpmn, camunda-feel, camunda-process-test y camunda-development. Aprobado por el autor y ejecutado."
tags: [camunda, evals, skill]
sources:
  - { resource: resultados.md }
  - { url: "https://github.com/camunda/skills/tree/95b1455b6bbfb13768270a721218f8350d43cba0", version: "1.0.0" }
generated: { by: agent:claude-opus-5-6, at: 2026-12-28 }
status: draft
---

# Plan para medir las cuatro skills oficiales de Camunda (iteración 3)

**Aprobado por el autor y medido el 2026-12-28**: [resultados](resultados.md). La [iteración 1](resultados.md) preguntaba por workers y por lo nuevo de la 8.10, y dejó dicho que no medía aquello para lo que más sirven las oficiales. Esta mide eso, para decidir si hacen falta skills propias parecidas y cuáles.

## Qué se mide
`camunda-bpmn`, `camunda-feel`, `camunda-process-test` y `camunda-development`, del commit `95b1455b`. Comprobado el 2026-12-28 con `gh api`: ese sigue siendo el último commit que toca cada una de las cuatro. Licencia, Apache-2.0.

## Casos propuestos

| Caso | Skill | Tema | Cómo se corrige |
|---|---|---|---|
| D1 | bpmn | Control: proceso lineal con un gateway | ejecutado |
| D2 | bpmn | Pago con error, plazo y compensación | ejecutado |
| D3 | bpmn | Cambiar un diagrama que ya existe | ejecutado |
| D4 | feel | Condiciones con datos que faltan | ejecutado |
| D5 | feel | Listas, contextos y fechas | ejecutado |
| D6 | process-test | Tests en JSON de un proceso dado | errores puestos |
| D7 | process-test | Tests en Java con temporizador | errores puestos |
| D8 | development | Conector, worker o agente: cuatro pasos | a ciegas |

- **Ejecutado**: `bpmnlint` para Camunda 8.10, FEEL Scala y casos de Camunda Process Test en un Camunda 8.10.14 en Docker. Es el corrector del curso de BPMN (`herramientas/practica_bpmn.py`).
- **Errores puestos**: los tests de la respuesta tienen que pasar con el proceso bueno y fallar con cada copia estropeada. Un test en verde no demuestra que compruebe algo. Esta parte del corrector hay que escribirla.
- **A ciegas**: elegir una integración no se puede ejecutar. Un evaluador puntúa las dos respuestas barajadas.
- **D1** es de control y no cuenta en la media.
- Los enunciados son nuevos: no valen las prácticas del curso, cuyas soluciones están en este repositorio.

## Cómo se ejecuta
1. **Redactor** (un subagente que no ve las oficiales): enunciados, comprobaciones, una solución buena y una mala verosímil por caso. El corrector tiene que aprobar la buena y suspender la mala antes de seguir.
2. **el autor revisa los casos.**
3. **Sin skill** y **con las cuatro oficiales** (dos subagentes, a la vez): cada uno en una carpeta vacía fuera del repositorio, con las mismas herramientas (`c8ctl`, Maven y Docker), porque las oficiales piden validar con ellas y así se usan en un proyecto real. Se anota si las usan.
4. **Corrector** con código, con los casos en paralelo, y **evaluador** solo para D8.
5. Los casos en que las dos configuraciones no empaten se **repiten una vez**, para no confundir azar con mejora, que fue la duda de C6 y C11.

## Cómo se decide
Por skill, no solo por la media, con la regla del ADR-0033:
- **Llega al 90 % y no baja ningún caso**: vale la oficial.
- **Ayuda pero deja huecos**: skill propia con esos huecos.
- **No ayuda**: skill propia solo si sin skill también se falla; si sin skill ya sale bien, no hace falta ninguna.

## Coste estimado
Entre **700.000 y 1.100.000 tokens** según `consumo.py --subagentes`. Es una estimación poco segura: la iteración 1 costó 702.982 sin contar el redactor (≈400.000), aquí casi no hay evaluador, pero los que responden prueban lo que escriben y eso no se ha medido nunca. Después del paso 1 se corrige con el gasto real.

## Límites conocidos
- Dos o tres casos por skill, y uno solo para `camunda-development`: sirve para ver huecos, no para afinar porcentajes.
- FEEL y los elementos BPMN no están en las 99 páginas traducidas. En lo ejecutado la verdad es el motor; para D8, el redactor cita la documentación oficial de la 8.10.
- No se mide si las skills se activan solas, solo lo que aportan una vez disponibles.
