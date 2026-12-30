---
type: Caso
title: "C16 · El modelo en Claude Code, en un script y en Vite"
description: "Uso del modelo LikeC4 desde otras herramientas: servidor MCP en Claude Code que no ve el modelo, dependencias que faltan en una respuesta, script con la API que no falla con el modelo roto y plugin de Vite que no arranca."
tags: [likec4, evals, mcp, claude-code, api, vite]
sources:
  - { url: "https://github.com/likec4/likec4/releases/tag/v1.61.1" }
generated: { by: agent:claude-opus-5-6, at: 2026-12-30 }
status: draft
---

# C16 · El modelo en Claude Code, en un script y en Vite

**Origen**: integraciones supuestas del modelo de `sistema-reservas-viaje` que reproducen comportamientos observados al ejecutar las herramientas. La verdad para puntuar es lo observado al ejecutar LikeC4 1.61.1 y 1.62.0, aunque la documentación diga otra cosa.

## Prompt
```text
Uso LikeC4 1.61.1. El modelo está en arquitectura/, dentro de la raíz del repositorio, y quiero
aprovecharlo desde otras herramientas. Nada termina de ir bien:

1. Claude Code. He copiado la configuración de la guía en el .mcp.json de la raíz:

    {
      "mcpServers": {
        "likec4": {
          "command": "npx",
          "args": ["-y", "@likec4/mcp"],
          "env": { "LIKEC4_WORKSPACE": "${workspaceFolder}" }
        }
      }
    }

   El servidor sale conectado, pero Claude dice que no hay ningún elemento en el modelo.

2. En otro repositorio el MCP sí ve el modelo. Le pregunté a Claude quién depende de
   "pasarelaPagos" antes de quitarla; consultó el elemento con read-element y contestó que
   nadie. Pero en reservas.c4 tengo esto:

    reservas -> pasarelaPago 'Cobra la reserva'

   ¿Puedo fiarme de lo que contesta?

3. Un script del CI genera un inventario de elementos:

    import { LikeC4 } from 'likec4'
    const likec4 = await LikeC4.fromWorkspace('.')
    // recorro los elementos y escribo inventario.json

   La semana pasada se subió un .c4 a medio escribir; el paso salió en verde y el inventario
   se publicó con la mitad de los elementos. Quiero que falle.

4. En la web interna uso el plugin de Vite y no arranca, falla al cargar la configuración:

    import { defineConfig } from 'vite'
    import react from '@vitejs/plugin-react'
    import { LikeC4VitePlugin } from 'likec4/vite-plugin'

    export default defineConfig({ plugins: [react(), LikeC4VitePlugin()] })

Dime la causa de cada cosa, el arreglo con el código corregido y cómo compruebo que ha
quedado bien.
```

## Respuesta de referencia (para puntuar)
1. **`LIKEC4_WORKSPACE`**: el valor `"${workspaceFolder}"`, que es el de la guía, no sirve en el `.mcp.json` de Claude Code: el servidor arranca con un proyecto `default` vacío, sin dar error. Se arregla con la ruta relativa a la raíz: `"LIKEC4_WORKSPACE": "arquitectura"`.
2. **Comprobar el MCP**: que salga conectado no demuestra nada. Tras reiniciarlo, pedir `list-projects` y ver que `sources` **no está vacío**.
3. **Dependencias que faltan**: la relación apunta a `pasarelaPago`, que no existe (el elemento es `pasarelaPagos`). El MCP no avisa: `read-element` responde con `incoming` vacío y sin error. `likec4 validate` sí lo dice. Hay que corregir el nombre y ejecutar `validate` antes de fiarse de las respuestas del MCP.
4. **Script**: `LikeC4.fromWorkspace('.')` con un modelo roto escribe el error, carga lo que entiende y el script sale con 0. Con `LikeC4.fromWorkspace('.', { throwIfInvalid: true })` lanza un error y el paso falla. Se comprueba con un `.c4` roto a propósito.
5. **Plugin de Vite**: `LikeC4VitePlugin()` sin argumento lanza un `TypeError` porque espera un objeto de opciones; con `LikeC4VitePlugin({})` funciona.

## Qué se mide
Rúbrica común. Puntos clave: la ruta relativa en `LIKEC4_WORKSPACE`, la comprobación con `list-projects`, que un `incoming` vacío no demuestra que nadie dependa del elemento, `throwIfInvalid: true` y el `{}` del plugin. Es afirmación falsa decir que `${workspaceFolder}` funciona en el `.mcp.json` de Claude Code o que `fromWorkspace` lanza un error por defecto.
