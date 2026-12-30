# LikeC4: what fails without failing

Behaviour **observed by running** LikeC4 1.61.1 and 1.62.0 on a real model (2026-12-30), not taken from the docs. Most cases below end with `✓ Valid` or exit code 0 although something is missing or broken. Read it before trusting a green `validate`, `build` or `export`, before writing CI checks, and when a view, a step, a project setting or a relationship "disappears". Unless a version is named, both behave the same.

## The rule

1. Run `likec4 validate` on the whole workspace **before** `build`, `export`, `gen` or a Model API script, and again after `diff apply` or `safe-delete`. Do not add `--file` to that check.
2. **Read the output even when it ends in `✓ Valid`.** Three problems are only log lines. They are not counted as warnings: `--max-warnings 0` still exits 0, and `--json` reports `"valid": true` with empty `errors` and `warnings`.

| Log line | What really happened |
|---|---|
| `Failed to register config file` | The **whole** project config is ignored: name, title, `include`, `exclude`, styles |
| `Cannot place deployment group "…"` | The **whole deployment view** is missing from the model, the site and the exports |
| `Sequence view does not support nested actors` | One or more **steps are missing** from a sequence view |

A CI step that catches them (bash):

```sh
set -o pipefail
npx likec4 validate --max-warnings 0 2>&1 | tee validate.log
if grep -E "Failed to register|Cannot place deployment group|does not support nested actors" validate.log; then
  exit 1
fi
```

The texts are log messages, not a documented contract: check them again when you upgrade LikeC4.

## Commands that end with exit code 0 on a broken model

| Command | With an error in the model |
|---|---|
| `validate --file a.c4` | Prints the error, then `✓ Valid` and exit 0 if the error is in **another** file. `--file` filters the verdict, not only the list |
| `build` | Prints the error, builds the site anyway, exit 0 |
| `export png` | Can export only some views (10 of 11 in the test) and exit 0. Other errors do stop it |
| `export json` | Writes the file from what it could parse, exit 0 |

`validate` without `--file` exits 1 in all these cases. In `likec4 … Invalid <file>` blocks, `Line N` counts from **0**: `Line 42` is line 43 of the file. Positions written as `file.c4:43:5` count from 1.

## Config

- An invalid value makes LikeC4 drop the whole file, not the field. Seen with a dot in `name` (`reservas.viaje`) and with an absolute path in `include.paths` (the latter only run on 1.61.1).
- `node_modules` is always skipped, also with your own `exclude`. The docs say the default `["**/node_modules/**"]` is replaced by yours, but there is no need to repeat it.

## Dynamic views in sequence

A container **can** be an actor. What fails is a container and one of its descendants in the same sequence:

```likec4
dynamic view broken {
  variant sequence
  camunda -> shop.orders 'to the container'        // this step disappears
  camunda -> shop.orders.cancel 'to its child'     // this one stays
}
```

With only the first step, `shop.orders` is drawn as an actor. The docs still say "only leaf elements", so leaf elements remain the safe advice; do not tell the user that a container alone will fail.

## Groups drawn empty

A `group` written **after** a predicate that already includes its members (`include prod.**`) is drawn empty, without an error or a log line. Put the groups first and the general `include` last.

## Diffs and safe delete

- **A view in a diff with an id already in use**: the docs list it as a validation error, but `validate` says `✓ Valid`. `diff apply` then **writes the files**, reports `Duplicate view '…'` and exits 1. Commit before applying.
- **A dynamic view added by a diff, in `likec4 start`**: in 1.61.1 it is not listed and its URL says `The diagram … does not exist or contains errors`, although the diff is fine; it opens in the site made by `likec4 build`. Fixed in 1.62.0.
- **`safe-delete` without `--dynamic-steps`**: deletes the element, leaves the steps that use it, and exits 1 with `error(s) left to fix manually`. Running it again with the flag does not help, because the element is gone. Look at `--dry-run` and pass every flag the first time.
- `safe-delete` accepts `--dry-run`, `--orphans`, `--scoped-views`, `--dynamic-steps`, `--json` and `--project`.

## Model API

`LikeC4.fromWorkspace(path)` prints the errors and **loads what it could parse**, so a script or an architecture test can pass on a broken model. Use:

```js
const likec4 = await LikeC4.fromWorkspace('.', { throwIfInvalid: true })
const model = await likec4.computedModel()   // async: without await, model.elements() is a TypeError
for (const el of model.elements()) console.log(el.id, el.title)
```

## MCP server (`@likec4/mcp`)

- **Claude Code does not expand `${workspaceFolder}`**, which the LikeC4 guide uses: it is a VS Code variable. The server starts, looks for a folder with that literal name and serves an empty `default` project. Use a path relative to the project root:

```json
{
  "mcpServers": {
    "likec4": {
      "command": "npx",
      "args": ["-y", "@likec4/mcp@1.61.1"],
      "env": { "LIKEC4_WORKSPACE": "architecture" }
    }
  }
}
```

- A misspelled folder gives the same empty project. To check, call `list-projects`: `sources` must not be empty.
- **A relationship that points to an unknown element is left out without a word**: `read-element` answers with empty `incoming` and `outgoing`. Before concluding that "nothing calls X", run `likec4 validate`.

## Vite plugin

`LikeC4VitePlugin()` fails with `Cannot destructure property 'environments' of 'undefined'`. Pass an object, even an empty one: `LikeC4VitePlugin({})`.

## What 1.62.0 changes for this skill

This skill is checked against the 1.61.1 docs. Verified by running 1.62.0:
- Element `with { … }` in **deployment views** works: `title` and `color` are applied, and `navigateTo` is no longer required. In 1.61.1 only `navigateTo` is applied, and without it the element is not included.
- The dynamic view of a diff opens in `likec4 start`.

From its release notes, not run here: `rank` in deployment views, `metadata` on element kinds, `extend` can set a missing `description`, `summary` or `technology`, a third `autoLayout` number for the space between compounds, and `--concurrency` in `export png/jpg`. Check the installed version (`npx likec4 --version`) before using them.

Source: runs of the CLI, `likec4/vite-plugin`, the Model API and `@likec4/mcp`; https://github.com/likec4/likec4/releases/tag/v1.62.0
