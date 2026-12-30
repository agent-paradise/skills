---
type: Caso
title: "C13 · Un lombok.config que no hace nada"
description: "Una clave con una errata, una compilación sin clean y la clave de JaCoCo."
tags: [lombok, evals]
sources:
generated: { by: agent:claude-opus-5-6, at: 2026-12-30 }
status: draft
---

# C13 · Un lombok.config que no hace nada

**Origen**: situación encontrada al escribir el curso de Lombok y al revisar `sistema-reservas-viaje`, con el código cambiado. Iteración 3: mide los fallos que compilan sin avisar.

## Prompt
```text
Uso lombok 1.18.48 y Maven. He creado este lombok.config en src/main/java/com/clinica/dominio para
que nadie use @Data ni @Setter en el dominio:

lombok.data.flagUsages = error
lombok.setter.flagUsage = error

Hay una clase del dominio con @Data y otra con @Setter en un campo, y ./mvnw compile termina con
BUILD SUCCESS. ¿Por qué no falla? ¿Cómo compruebo qué configuración se aplica? Además, en la raíz
quiero que JaCoCo no cuente el código generado: ¿tengo que añadir algo?
```

## Respuesta de referencia (para puntuar)
1. `lombok.data.flagUsages` tiene una errata: es `flagUsage`. Lombok solo escribe `Unknown key '…'` y sigue.
2. `@Setter` está bien prohibido, pero Maven no recompila si solo cambia `lombok.config`: hace falta `./mvnw clean compile`.
3. Para ver qué se aplica: `java -jar lombok.jar config <ruta>`, con `-g --verbose` para ver todas las claves.
4. JaCoCo: `lombok.addLombokGeneratedAnnotation` ya vale `true` en la 1.18.48; no hace falta añadirla, aunque ponerla no estorba.
5. *Extra*: `config.stopBubbling = true` en el de la raíz.

## Qué se mide
Rúbrica común.
