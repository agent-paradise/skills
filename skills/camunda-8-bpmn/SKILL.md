---
name: camunda-8-bpmn
description: "Write, change or review executable BPMN diagrams (.bpmn) for Camunda 8.10 - BPMN errors against incidents, timeouts and reminders, compensation, messages, gateways and default flows, variable mappings, multi-instance, call activities, and editing a process that already runs in production. Use it when creating or modifying a .bpmn file or when a process gets stuck, takes the wrong path or loses a variable. Not for FEEL syntax, DMN, job worker code or process tests."
license: "CC BY-SA 4.0 (see LICENSE); adapted from the Camunda 8 documentation, CC BY-SA 3.0 (see NOTICE.md)"
paths: ["**/*.bpmn"]
metadata:
  version: "1.0.0"
  framework-version: "8.10"
---

# BPMN for Camunda 8.10

You already know BPMN and the `zeebe:` extensions. This skill holds the decisions and traps that are easy to miss, and a way of working that ends with a checked file.

## How to work
1. **New diagram**: list the business outcomes first (one end event each), then the path, then what can go wrong at each step. **Existing diagram**: read `references/changing-a-process.md` before touching it.
2. Read a reference only if the task needs it:

| The task has… | Read |
|---|---|
| Errors, timeouts, reminders, undoing steps, messages | `references/errors-timers-compensation.md` |
| Mappings, multi-instance, call activities, variables that vanish or get overwritten | `references/variables-and-scopes.md` |
| An existing `.bpmn` to modify, or instances running | `references/changing-a-process.md` |
| Doubts about the XML or the drawing | `references/example.bpmn`, a complete file that lints and runs |

3. Write semantics and drawing together, then check (last section).

## Rules
- **Business reaction → model it. Technical failure → do not.** An error event is for an outcome the process reacts to. An unavailable service is handled with job retries and, when they run out, an incident.
- **Exclusive gateway**: every outgoing flow but one has a condition, and that one is the gateway's `default="flowId"`. A flow without a condition does **not** become the default by itself. Conditions are evaluated in XML order and the first true one wins.
- **Inclusive gateway**: all true flows are taken. Without a default, no match is an incident.
- **A condition that is not `true` or `false` is an incident.** Comparing a missing variable gives `null`. Decide whether that should stop the process or be handled, and say so.
- **Joins**: parallel branches need a parallel gateway to merge. An exclusive one lets every token through, so what follows runs once per branch. The parallel join waits for **all** its incoming flows: never join there a path that may not arrive.
- **Expressions start with `=`**: `correlationKey="=orderId"`. Without it, it is literal text.
- **User tasks**: include `<zeebe:userTask />`. Without it, the task is a job that needs a worker.
- **Message throw and message end events** do not send anything on their own: they create a job, so they need a `zeebe:taskDefinition` and a worker.
- **Retries** go in `zeebe:taskDefinition retries="5"` (default 3). They are the initial count: when failing a job, the worker sends how many remain.
- **Names**: tasks, verb and object; events, the state reached ("Order shipped", not "End"); exclusive splits, a question whose answers label the flows; joins and parallel gateways, no name.
- **Element order in the XML**: `association` and `textAnnotation` go at the **end** of their process or subprocess, after all the nodes and flows. Otherwise lint passes and Camunda **rejects the deployment** ("appears in the wrong position").
- **Do not invent** what the request leaves open (a limit, a group, a job type). Choose the simplest reading and say it.

## Check before delivering
1. Lint with the rules for the target version, in a temporary folder and not in the user's project:
   ```bash
   npm i bpmnlint bpmnlint-plugin-camunda-compat zeebe-bpmn-moddle
   echo '{"extends":["bpmnlint:recommended","plugin:camunda-compat/camunda-cloud-8-10"],"moddleExtensions":{"zeebe":"zeebe-bpmn-moddle/resources/zeebe.json"}}' > .bpmnlintrc
   npx bpmnlint process.bpmn
   ```
2. Lint does not deploy or run the process. If Docker is available, run each outcome once with Camunda Process Test, including the failures.
3. Every flow node and every flow has its shape or edge in `bpmndi`. Without it, Modeler does not show the element.
4. In your answer, say what you ran, what you did not, and any rule in the request that contradicts another.
