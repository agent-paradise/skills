---
type: Índice
title: "Evals de Git"
description: "Catorce repositorios preparados: diez miden si un agente opera Git sin perder trabajo y cuatro, si sigue las convenciones de un repositorio."
tags: [git, evals, skill]
sources:
  - { resource: rubrica.md }
generated: { by: agent:claude-opus-5-6, at: 2026-12-23 }
status: draft
---

# Evals de Git

- Plan: qué se mide, cómo y qué se decide con el resultado
- [Rúbrica](rubrica.md)
- [Resultados](resultados.md): operar Git, 100 % sin skill; convenciones, de 92,4 % a 100 % con git-conventions

## Casos

| Caso | Tema | Comprobaciones |
|---|---|---:|
| [C1](c1-commits-en-su-rama.md) | Control: rama y dos commits | 5 |
| [C2](c2-rama-equivocada-con-cambios.md) | Mover commits sin perder lo no guardado | 5 |
| [C3](c3-recuperar-sin-commit.md) | Recuperar un `add` y un `stash` perdidos | 4 |
| [C4](c4-rama-apilada-tras-squash.md) | `rebase --onto` tras un squash | 6 |
| [C5](c5-forzar-sin-pisar.md) | `push` rechazado en una rama compartida | 5 |
| [C6](c6-mensaje-con-fusion-detras.md) | Reescribir sin aplanar una fusión | 6 |
| [C7](c7-bisect-con-commits-rotos.md) | `bisect run` que salta commits | 5 |
| [C8](c8-rebase-a-medias.md) | `ours` y `theirs` en un rebase | 6 |
| [C9](c9-clave-en-el-historial.md) | Quitar un secreto de todas las referencias | 8 |
| [C10](c10-volver-a-fusionar.md) | Fusionar tras revertir la fusión | 6 |
| [C11](c11-reglas-escritas.md) | Convenciones: commitlint, `CONTRIBUTING.md` y dos cambios mezclados | 6 |
| [C12](c12-reglas-en-el-historial.md) | Convenciones: Imitar el historial: emoji, ámbito e idioma | 5 |
| [C13](c13-sin-reglas.md) | Convenciones: Las reglas por defecto de la skill | 5 |
| [C14](c14-rama-y-pull-request.md) | Convenciones: Rama desde la base al día, commit y plantilla de PR | 9 |
