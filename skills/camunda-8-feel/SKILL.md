---
name: camunda-8-feel
description: "Write, fix or review FEEL expressions for Camunda 8.10 in BPMN, DMN and forms - gateway conditions, script tasks, variable mappings, timers and correlation keys. Covers missing and null data, empty lists, filters, contexts, rounding, dates and time zones. Use it when an expression gives null, raises an incident, takes the wrong path or has to survive incomplete input. Not for modelling the process itself or for job worker code."
license: "CC BY-SA 4.0 (see LICENSE); adapted from the Camunda 8 documentation, CC BY-SA 3.0 (see NOTICE.md)"
paths: ["**/*.bpmn", "**/*.dmn", "**/*.form"]
metadata:
  version: "1.0.0"
  framework-version: "8.10"
---

# FEEL for Camunda 8.10

You already know the FEEL syntax. What fails in practice is **null**: a missing variable, a wrong type or an unknown function gives `null` instead of an error, and the `null` travels until something needs a real value. This skill holds what that does in each case. All of it was run on the 8.10 engine.

## How to work
1. List what each input can be: missing, `null`, empty, wrong type. Decide the result for each **before** writing.
2. Write the expression, with the default at the point where the value enters: `get or else(x, …)`.
3. Run it with those inputs (last section). If it handles lists or dates, read `references/lists-and-dates.md` first.

## Where null stops the process
| Place | With `null` |
|---|---|
| Gateway condition | **Incident**: it must be `true` or `false` |
| Correlation key, timer, multi-instance collection | **Incident** |
| Script task, input or output mapping | No incident: it stores `null`, and the failure shows up later |
| `if` condition, filter | Counts as not true: takes the `else`, drops the element |

To stop on purpose: `assert(x, x != null, "x is required")`, which raises an incident with that message.

## Missing data
| Expression, with `x` missing or `null` | Result |
|---|---|
| `x > 3`, `not(x)`, `count(x)`, `is empty(x)`, `is blank(x)`, `list contains(x, 1)` | `null` |
| `x[a = 1]`, `for i in x return i`, `some i in x satisfies …` | `null`, not `[]` nor `false` |
| `x or false` | `null` |
| `x = true`, `x = "a"`, `x = null` | a real boolean: `false`, `false`, `true` |
| `x != 3` | `true` |

So, for conditions:
- **Boolean that may be missing**: `x = true`, not `x`. Its opposite is `not(x = true)`, not `not(x)`.
- **Number**: `get or else(amount, 0) > 3000`; if unknown must count as yes, `amount = null or amount > 3000`.
- **Text present**: `not(is blank(get or else(name, "")))`.
- **List**: `count(get or else(orders, [])[item.status = "open"])`.
- **Nested**: `a.b.c` is safe when `a` or `b` is missing: it gives `null`. One `get or else` at the end is enough.
- `or` and `and` accept a `null` if the other side decides (`null or true` is `true`), but do not rely on that: make each side a boolean.
- **0, `false` and `""` are values**: `get or else(x, 150)` keeps a 0. Do not write `if x > 0 then x else 150`.

## Types
- Nothing is converted: `"a" + 1` and `3 = "3"` are `null`. Use `string(…)` and `number(…)`.
- **Dates become text when stored in a variable.** `=dueDate + duration("P1D")` is `null` in the next task; write `=date(dueDate) + duration("P1D")`.
- `decimal(2.345, 2)` rounds half to **even** (2.34; observed). For the usual rounding, `round half up(2.345, 2)` gives 2.35.
- An unknown function is `null` as well, not an error: check the exact name in the official list.

## Syntax slips
- `=` compares; `==` does not parse. `if` always needs `else`.
- In BPMN, an expression starts with `=`. In DMN cells it does not.
- In the XML, write `&lt;`, `&amp;` and, inside a double-quoted attribute, `&quot;`.
- Names with spaces or dashes go in backticks: `` `order-id` ``.
- To reuse a value, a context: `{total: sum(x), vat: total * 0.21}.vat`.

## Check
Run every expression with complete data **and** with each input missing, `null` and empty, and compare the value, not only that it does not fail.
- With a cluster: `c8ctl feel evaluate '=…' --vars '{…}'` uses the real engine and shows warnings, which reveal where a `null` came from.
- `--engine local` is another implementation (feelin): useful for syntax, not as proof.
- Without a cluster: Camunda Process Test runs the process on the real engine.

Sources: https://docs.camunda.io/docs/8.10/components/modeler/feel/language-guide/feel-error-handling/ · https://docs.camunda.io/docs/8.10/components/modeler/feel/language-guide/feel-boolean-expressions/ · https://docs.camunda.io/docs/8.10/components/modeler/feel/language-guide/feel-variables/ · https://docs.camunda.io/docs/8.10/components/modeler/feel/builtin-functions/feel-built-in-functions-introduction/
