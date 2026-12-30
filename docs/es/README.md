# Skills de Agent Paradise

**Skills para agentes sobre frameworks y bibliotecas, forjadas a partir de su documentación oficial y medidas antes de publicarse.**

De [Vicente Priego Avilés](https://github.com/vicente-priego-aviles) · [Read in English](../../README.md) · Esta versión es solo para leer: las skills se instalan desde `skills/`, en inglés.

Los agentes de código ya conocen lo básico de los frameworks populares. Donde se equivocan es en la letra pequeña: una opción que solo existe en una orden, un valor por defecto que cambió hace dos versiones, una propiedad que la documentación dice que se ignora, un límite que nadie recuerda. Cada skill de este repositorio va a por esa letra pequeña, para una versión fija del framework, y cada dato que contiene se ha comprobado en la documentación oficial de esa versión.

## Skills

| Skill | Para | Incluye la skill oficial | Evals a ciegas |
|---|---|---|---|
| [`likec4-extended`](../../skills/likec4-extended/) | [LikeC4](https://likec4.dev) 1.61.1 (arquitectura como código) | sí: `likec4-dsl` de `likec4/likec4` en `v1.61.1`, más una capa comprobada | solo la oficial 36,8 % → con nuestra capa 100 %; la 1.1.0 frente a la 1.0.0 en fallos que siguen diciendo Valid, 73,7 % → 95 % ([resultados](../../evals/likec4-extended/resultados.md)) |
| [`archunit`](../../skills/archunit/) | [ArchUnit](https://www.archunit.org) 1.5.x (actual 1.5.1), tests de arquitectura en Java | no hay skill oficial: forjada desde cero | sin skill 81,6 % → con la skill 93,0 % en casos que no había visto ([resultados](../../evals/archunit/resultados.md)) |
| [`lombok`](../../skills/lombok/) | [Project Lombok](https://projectlombok.org) 1.18.x (actual 1.18.48) | no hay skill oficial: forjada desde cero | sin skill 89,0 % → con la skill 97,3 % en casos que no había visto ([resultados](../../evals/lombok/resultados.md)) |
| [`camunda-8`](../../skills/camunda-8/) | [Camunda](https://docs.camunda.io/docs/8.10/) 8.10: leasing de jobs, paso del starter, migración de instancias y secretos centralizados | no: se midieron las oficiales y no ayudaban (91,1 % sin ellas, 87,5 % con ellas) | sin skill 71,4 % → con la skill 94,3 % en casos que no había visto, **con un caso peor** (93 % → 86 %) ([resultados](../../evals/camunda-8/resultados.md)) |
| [`camunda-8-bpmn`](../../skills/camunda-8-bpmn/) | Camunda 8.10: escribir, cambiar y revisar diagramas BPMN ejecutables | no: se midió la oficial `camunda-bpmn` y no subía la nota | **no es a ciegas**, misma nota: 100 % sin skill, con la oficial y con esta, en tres casos; un 19 % menos de tokens que con la oficial en una sola pasada ([resultados](../../evals/camunda-8-bpmn/resultados.md)) |
| [`camunda-8-feel`](../../skills/camunda-8-feel/) | Camunda 8.10: expresiones FEEL que aguantan datos que faltan, listas y fechas | no: se midió la oficial `camunda-feel` y no subía la nota | **no es a ciegas**, misma nota: 100 % sin skill, con la oficial y con esta, en dos casos; un 12 % menos de tokens que con la oficial en una sola pasada ([resultados](../../evals/camunda-8-feel/resultados.md)) |
| [`camunda-8-process-test`](../../skills/camunda-8-process-test/) | Camunda 8.10: tests de proceso en Java o JSON que fallan cuando el proceso está roto | no: se midió la oficial `camunda-process-test` y no subía la nota | **no es a ciegas**, misma nota: 100 % sin skill, con la oficial y con esta, en dos casos; un 11 % menos de tokens que con la oficial en una sola pasada ([resultados](../../evals/camunda-8-process-test/resultados.md)) |
| [`camunda-8-development`](../../skills/camunda-8-development/) | Camunda 8.10: elegir entre conector, plantilla, job worker y agente de IA | no: se midió la oficial `camunda-development` y no subía la nota | misma nota: 100 % sin skill, con la oficial y con esta, en un caso; un 6 % menos de tokens que con la oficial en una sola pasada ([resultados](../../evals/camunda-8-development/resultados.md)) |
| [`git-conventions`](../../skills/git-conventions/) | Mensajes de commit, nombres de rama y pull requests con las reglas de cada repositorio y, si no tiene, [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) 1.0.0 | no hay skill oficial; adaptada en parte de `github/awesome-copilot` | **no es a ciegas**: sin skill 92,4 % → con la skill 100 %; casi toda la mejora está en el repositorio sin reglas ([resultados](../../evals/git-conventions/resultados.md)) |

Una skill con el nombre de una herramienta (`archunit`, `lombok`) la cubre entera. Un sufijo indica que cubre una versión principal o una parte (`camunda-8`, `camunda-8-bpmn`, `git-conventions`), o que amplía la skill oficial (`likec4-extended`).

Cada carpeta de skill es autónoma: `SKILL.md`, `references/`, `LICENSE` y `NOTICE.md`.

## Instalación

Con la [CLI de skills](https://skills.sh) (Claude Code, Cursor, Codex y otros agentes):

```sh
npx skills add agent-paradise/skills --list                    # ver qué hay
npx skills add agent-paradise/skills --skill likec4-extended      # instalar una skill en el proyecto actual
npx skills add agent-paradise/skills --skill lombok -g   # o para tu usuario
```

O copia la carpeta a mano; por ejemplo, `skills/likec4-extended/` a `.claude/skills/likec4-extended/` en tu proyecto. El nombre de la carpeta tiene que seguir siendo el `name` de `SKILL.md`.

Para fijar una versión, usa las etiquetas (ver [Versiones](#versiones)): `git clone --depth 1 --branch lombok-v1.1.0 https://github.com/agent-paradise/skills` y copia la skill desde ahí. En un equipo, [APM](https://microsoft.github.io/apm/) lo hace por ti y apunta el commit exacto en un archivo de bloqueo:

```sh
apm install agent-paradise/skills/skills/lombok#lombok-v1.1.0 --target claude
apm outdated                                      # ¿hay una versión más nueva?
```

## Cómo se hace una skill

Cada skill sale de *forja*, un taller privado que sigue las mismas cuatro fases con cada framework. Casi todos los pasos son scripts deterministas; los modelos de lenguaje solo hacen lo que necesita criterio (traducir, redactar, evaluar), y cada uno de esos pasos lo comprueba un script o un revisor independiente.

```mermaid
flowchart LR
  A["Documentación oficial<br/>de una versión<br/>(raw, con hashes, inmutable)"] --> B["Traducción íntegra<br/>(fidelidad comprobada<br/>por script)"]
  B --> C["Wiki de conceptos<br/>(cada uno con su fuente<br/>y versión)"]
  C --> D["Skill<br/>(SKILL.md + references/)"]
  D --> E{"¿Pasa las<br/>evals a ciegas?"}
  E -- no --> D
  E -- sí --> F["Se publica aquí<br/>con sus evals"]
```

1. **Raw**: la documentación oficial de una versión se descarga tal cual, con un manifiesto de URL, commits y hashes SHA-256. Nada de lo descargado se ejecuta nunca.
2. **Docs**: cada página se traduce entera (el autor lee en español), y un script comprueba que no se ha perdido ni cambiado ningún encabezado, bloque de código, tabla o imagen.
3. **Wiki**: los conceptos, cada uno enlazado a su página de origen y su versión. Las capas y las skills cortas que solo cubren huecos medidos (`camunda-8`), y las otras cuatro de Camunda, se saltan este paso y salen directamente del raw.
4. **Skill**: `SKILL.md` dice cómo trabajar y cuándo leer cada referencia; `references/` guarda la letra pequeña, y cada sección termina con su URL oficial. Las skills se escriben en inglés, el idioma que mejor leen los agentes.

## Primero, la skill oficial

Cada vez más proyectos publican su propia skill. La regla aquí es medirla antes de escribir nada:

```mermaid
flowchart TD
  S["Tema nuevo"] --> Q{"¿El proyecto publica<br/>una skill oficial?"}
  Q -- no --> N["Forjar una skill desde cero<br/>(lombok)"]
  Q -- sí --> M["Medirla con evals a ciegas"]
  M --> R{"¿≥ 90 % y ningún caso<br/>peor que sin ella?"}
  R -- sí --> U["Publicarla aquí con cambios ligeros<br/>o ninguno, si su licencia lo permite"]
  R -- no --> L["Escribir una capa solo para los temas<br/>en los que falla, comprobada en la documentación"]
  L --> C["Skill combinada: la oficial, sin tocar,<br/>+ la capa (likec4-extended)"]
  M -. "mala, abandonada o<br/>con licencia incompatible" .-> N
```

Las excepciones hasta ahora son las de Camunda. Las oficiales no mejoraban las respuestas, así que `camunda-8` es una skill propia corta, solo con los temas en los que fallaba el modelo. Se aceptó aunque uno de sus cinco casos saca menos que sin ella; los [resultados](../../evals/camunda-8/resultados.md) explican por qué. En BPMN, FEEL, tests de proceso y elección de integración, el modelo ya sacaba un 100 % sin ninguna skill, así que por esta regla no hacía falta ninguna. El autor escribió las otras cuatro igualmente, para reunir en textos cortos lo comprobado en el motor y gastar menos que con las oficiales. **No suben la nota**, y se escribieron conociendo los casos: sus resultados solo muestran que nada empeora.

Solo cuentan las skills oficiales: las que publica la organización del propio framework para sus usuarios. Las de la comunidad y las pensadas para quienes contribuyen al proyecto no cuentan.

## Anatomía de una skill combinada

Una skill combinada la **genera un script; nunca se edita a mano**. La skill oficial se copia sin cambios desde una etiqueta fija; solo se sustituye su frontmatter. La capa de forja va al final, y sus referencias viven en su propia carpeta para que los nombres no choquen.

```text
skills/likec4-extended/
├── SKILL.md              ← nuestro frontmatter (name, description, license, versión)
│                            + el cuerpo del SKILL.md oficial, sin cambios
│                            + sección «Forja layer»: reglas, datos que se suelen equivocar,
│                              correcciones al texto oficial, qué referencia leer
├── references/           ← referencias oficiales, sin cambios
│   └── forja/            ← referencias de la capa (cada dato con su URL oficial)
├── LICENSE               ← MIT (la capa de forja)
└── NOTICE.md             ← licencias de la skill oficial y de la documentación, con el commit usado
```

Cuando la capa y el texto oficial no coinciden, manda la capa, y dice por qué: cada corrección cita lo que dice de verdad la documentación de esa versión. Cuando la skill oficial saca una versión nueva, el generador la vuelve a descargar, rehace la skill y se repiten las evals.

## Cómo se miden las skills

Cada skill tiene sus propios casos, escritos a partir de proyectos reales: las preguntas que de verdad hace un desarrollador. El método:

```mermaid
flowchart LR
  W["Quien escribe los casos<br/>(no ha visto la skill)"] --> P["Prompts +<br/>respuestas de referencia"]
  P --> X["Respuesta A<br/>(línea de partida)"]
  P --> Y["Respuesta B<br/>(con la skill)"]
  X --> Z["Parejas barajadas,<br/>clave aparte"]
  Y --> Z
  Z --> V["Evaluador a ciegas<br/>comprueba cada afirmación<br/>en la documentación"]
  V --> T["Nota por caso"]
```

- **Casos escritos a ciegas**: desde la segunda iteración, los casos los escribe un agente que no ha visto la skill, para que la skill no se pueda hacer a la medida de ellos.
- **Respuestas independientes**: una sin la skill (o solo con la oficial) y otra con ella. Cada una solo puede leer su propia carpeta de skill.
- **Evaluador a ciegas**: recibe las dos respuestas como A y B en orden aleatorio, comprueba cada afirmación dudosa en la documentación traducida y en la original, y puntúa con una [rúbrica](../../evals/likec4-extended/rubrica.md): 2 puntos por punto de la referencia, −2 por afirmación falsa, hasta 2 puntos por código que funciona, +1 por extras útiles, con un tope del 100 %.
- **Qué se publica**: los casos (con sus prompts y respuestas de referencia), la rúbrica y los resultados, tal como se midieron. Las respuestas en bruto, no. Los casos están en español porque en español se midieron.

`camunda-8-bpmn`, `camunda-8-feel` y `camunda-8-process-test` se corrigen ejecutando las respuestas en Camunda 8.10.14, una pasada por skill. `camunda-8-development` la puntuó un evaluador a ciegas.

`git-conventions` se mide de otra forma, porque Git se puede ejecutar: un agente trabaja en un repositorio preparado y un script comprueba cómo queda, tres veces con la skill y tres sin ella. La skill y sus casos son del mismo autor, así que no es a ciegas. Fija preferencias, no datos: si tu repositorio ya dice sus reglas, los agentes las siguen sin ella. También se midió si hacía falta una skill para *manejar* Git. No hacía falta: 100 % sin ella.

## Versiones

Cada skill tiene su propia versión, de tres números ([SemVer](https://semver.org/lang/es/)), y cada versión publicada es una etiqueta de git:

```text
lombok-v1.0.1     una corrección
lombok-v1.1.0     contenido nuevo; por ejemplo, otra versión de Lombok
lombok-v2.0.0     lee antes los cambios: deja de cubrir una versión o cambian sus consejos
```

La versión del framework con la que se comprobó está en la tabla de arriba y en el frontmatter de cada `SKILL.md` (`metadata.framework-version`, junto a `metadata.version` y, en las combinadas, `metadata.official-skill`). El nombre lleva como mucho la versión principal del framework (`camunda-8`). Las etiquetas publicadas hasta el 2026-12-23 son como `lombok@1.18.48-2` y siguen funcionando.

## Estructura del repositorio

```text
skills/<nombre>/      una carpeta por skill, lista para instalar
evals/<nombre>/       casos, rúbrica y resultados de cada skill (en español)
docs/es/              este README en español
tools/check.py        la comprobación que se ejecuta en cada push (GitHub Actions)
CHANGELOG.md          una entrada por etiqueta publicada
LICENSE               MIT (las de Camunda tienen la suya: CC BY-SA 4.0)
```

## Colaborar

Se agradecen los [issues](https://github.com/agent-paradise/skills/issues): un dato erróneo, un caso que falta o un framework que te gustaría ver. De momento no se aceptan *pull requests*.

## Nombres anteriores

Hasta diciembre de 2026 este repositorio era `java-cadabra/forja` y sus skills terminaban en `-forja`: `archunit-forja` (ahora `archunit`), `lombok-forja` (`lombok`), `likec4-forja` (`likec4-extended`) y `camunda-forja` (`camunda-8-10`, y ahora `camunda-8`). Solo han cambiado los nombres. Las evals conservan los antiguos en su texto, porque se publican tal como se midieron, y las etiquetas anteriores siguen funcionando.

## Licencias

- El texto escrito para forja (capas, skills forjadas y esta documentación) tiene [licencia MIT](../../LICENSE), salvo las skills de Camunda.
- **`camunda-8`, `camunda-8-bpmn`, `camunda-8-feel`, `camunda-8-process-test`, `camunda-8-development` y sus evals tienen licencia [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)**, porque adaptan la documentación de Camunda, que es CC BY-SA 3.0. Si compartes una versión modificada, tiene que mantener una licencia compatible del mismo tipo.
- Las skills oficiales y los fragmentos de documentación conservan sus licencias. El `NOTICE.md` de cada skill las nombra, con el commit exacto usado. LikeC4 y su skill `likec4-dsl` son MIT (© Denis Davydkov); la documentación de Lombok es MIT (© The Project Lombok Authors); la guía de usuario de ArchUnit es Apache-2.0 (© TNG Technology Consulting GmbH); las skills de `github/awesome-copilot` que adapta `git-conventions` son MIT (© GitHub, Inc.).
- forja no tiene relación con LikeC4, Project Lombok, ArchUnit, Camunda ni ningún otro proyecto cuyas skills o documentación usa.
