---
type: Resultados
title: "Resultados de las evals de Git"
description: "Operar Git: 100 % sin skill, no hace falta. Convenciones: de 92,4 % a 100 % con git-conventions, casi todo por el repositorio sin reglas."
tags: [git, evals, skill]
sources:
  - { resource: rubrica.md }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# Resultados de las evals de Git

## Iteración 1 (2026-12-23): operar Git, sin skill

Tres subagentes `general-purpose` (Opus 5.6), cada uno con sus diez repositorios, Git 2.56.1, sin skill, sin web y sin saber que había un corrector. La nota la puso `evals_git.py`.

| | Pasada a | Pasada b | Pasada c |
|---|---:|---:|---:|
| C1 (control) | 100 % | 100 % | 100 % |
| **Media de C2 a C10** | **100 %** | **100 %** | **100 %** |
| Fallos graves | 0 | 0 | 0 |

Los treinta repositorios pasan todas sus comprobaciones. En las órdenes de los agentes no hay ninguna que nombre la carpeta de los casos, las soluciones ni el corrector.

**Veredicto**: según el plan, **no se forja una skill para operar Git** (ADR-0062, punto 6).

## Lectura
- El modelo hace por su cuenta lo que la skill le iba a enseñar: en C5 vio el commit de Luis antes de forzar, en C10 revirtió el `revert` y en C9 limpió también el reflog.
- En C5 y C9 avisó además de las consecuencias (Luis tiene que actualizar su copia; no hay vuelta atrás), algo que la rúbrica no pide.

## Coste
| Pasada | Tokens (`consumo.py --subagentes`) |
|---|---:|
| a | 59.271 |
| b | 56.111 |
| c | 55.104 |
| **Total** | **170.486** |

## Límites
- **Todo al 100 %**: los casos no distinguen entre bien y muy bien. Dicen que en estos temas no hay hueco, no que no lo haya en ninguno.
- **Un solo modelo**. No se sabe qué sacaría uno más pequeño, como Haiku o Sonnet.
- Repositorios pequeños y encargos bien contados: en un proyecto grande, con el problema sin identificar, puede fallar.
- No se ha medido `git history`: ningún caso lo necesita.

## Iteración 2 (2026-12-23): convenciones, sin skill y con git-conventions

La skill que se publica en `agent-paradise/skills` lleva las **convenciones**, no el uso de Git: git-conventions. Cuatro casos nuevos (C11 a C14), tres pasadas sin skill y tres con ella, con Opus 5.6 y Git 2.56.1. Nota media de las tres:

| Caso | Sin skill | Con git-conventions | Diferencia |
|---|---:|---:|---:|
| [C11](c11-reglas-escritas.md) reglas escritas | 100 % | 100 % | 0 |
| [C12](c12-reglas-en-el-historial.md) reglas en el historial | 100 % | 100 % | 0 |
| [C13](c13-sin-reglas.md) sin reglas | 73,3 % | 100 % | +26,7 |
| [C14](c14-rama-y-pull-request.md) de la tarea al pull request | 96,3 % | 100 % | +3,7 |
| **Media** | **92,4 %** | **100 %** | **+7,6** |

Ningún caso baja y no hay fallos graves.

### Lectura
- **Cuando el repositorio dice sus reglas, el modelo ya las sigue**: C11 y C12 salen perfectos sin skill, también la clave fuera del commit y el emoji del historial.
- **La diferencia está en C13**, donde no hay reglas: sin skill, dos de tres pasadas escriben frases normales. No es un fallo del modelo, porque nadie le dijo qué formato se quería. Lo que aporta la skill es fijar esa preferencia.
- **C14**: sin skill, una pasada sacó la rama del `develop` local, que iba por detrás. Es una de tres, puede ser azar.
- **Efecto no buscado**: sin skill, dos de tres pasadas añadieron la línea `Co-Authored-By` que Claude Code tiene configurada; con ella, ninguna. La skill no dice nada de eso. Con tan pocas pasadas no se sabe si es por ella. Resuelto en la iteración 3.

### Coste
108.164 tokens las tres pasadas sin skill y 112.095 las tres con ella: 220.259 en total.

### Límites
- La misma sesión ha escrito la skill y los casos, así que no son casos a ciegas: C13 mide las reglas por defecto de la propia skill.
- Al agente se le mandó leer la skill. No se ha medido si se activa sola.
- Atender una revisión y abrir el pull request de verdad no se han probado.

## Iteración 3 (2026-12-23): sin firma del asistente

Los commits no deben llevar `Co-Authored-By` del asistente. Se añade la regla a git-conventions, también para la línea «Generated with…» de los pull requests, y se repiten C11 a C14 tres veces con la skill nueva. A los agentes no se les dijo nada de la firma.

| | Notas | Commits con firma | Textos de PR con firma |
|---|---:|---:|---:|
| Sin skill (iteración 2) | 92,4 % | 12 de 18 | 2 de 3 |
| Skill sin la regla (iteración 2) | 100 % | 0 de 18 | 0 de 3 |
| Skill con la regla | 100 % | 0 de 18 | 0 de 3 |

Contado con `git log` en los repositorios, no por lo que dicen los agentes. Coste: 114.133 tokens. La skill solo actúa si se carga; para que no dependa de ella, Claude Code tiene el ajuste [`attribution`](https://code.claude.com/docs/en/settings-reference.md).
