---
name: camunda-8-development
description: "Decide how a step of a Camunda 8.10 process talks to another system or runs code, choosing between a built-in connector, a connector template, a custom connector with the SDK, a job worker or an AI agent, and plan what it needs in production (secrets, retries, idempotency, private networks, human approval). Use it when a process must call an API, a database, Slack, Kafka, an LLM or your own code, receive a webhook or a message, or when reviewing such a choice. Not for drawing the BPMN or writing FEEL."
license: "CC BY-SA 4.0 (see LICENSE); adapted from the Camunda 8 documentation, CC BY-SA 3.0 (see NOTICE.md)"
metadata:
  version: "1.0.0"
  framework-version: "8.10"
---

# Connector, worker or agent in Camunda 8.10

Decide **step by step**, not once for the whole project: one process can mix all of them.

## Ask in this order
1. **Is the path to the result unknown in advance?** Free text to investigate, sources consulted in a different order each time → **AI agent**, only for that part. If the steps are known, it is not an agent, even when one of them calls an LLM: that is a connector call.
2. **Does something outside start or wake up the process?** → **inbound connector** (webhook, subscription or polling), or your application calling the API to create an instance or correlate a message. A job worker only does work the engine hands out.
3. **Is there logic of your own?** Rules, a library, your database, several calls that belong together, tests you want to keep → **job worker** in your application.
4. **Is there a built-in connector and does configuring it suffice?** → use it as it is.
5. **Is it one call to a REST, SOAP or GraphQL API?** Used once → the protocol connector. Repeated, or modelled by people who should not see the technical part → a **connector template** on top of it.
6. **Anything else that several teams reuse** (its own protocol, a client library, an inbound trigger of its own) → **custom connector** with the Connector SDK, in Java.

When torn between a worker and a connector, the documentation prefers your own code unless there is a good reason for the connector, and advises against extracting custom connectors too early: once shared, they are hard to change.

| | Built-in connector | Template | SDK connector | Job worker | AI agent |
|---|---|---|---|---|---|
| Code to write | none | none (JSON) | Java | any language with a client | none, plus its tools |
| Who runs it | connector runtime | the same runtime | your own runtime | your application | connector runtime, with an LLM |
| Tests with mocks | hard | hard | yes | yes | needs evaluation |
| Its main cost | limited to its options | versions to maintain | another service to operate | your team maintains it | variable result and cost |

## Justify each choice
For each step give the choice, the reason, **the nearest alternative and why not**, how it is set up, and what production needs. Typical near misses:
- An SDK connector where a template is enough: it is only one HTTP call.
- The SQL connector for a write with rules of your own: the logic ends up split between the diagram and the code.
- A worker to post a chat message: code to maintain that adds nothing.
- An agent for a fixed sequence, or a rigid gateway tree for an open investigation.
- An agent that also takes the final decision: it should prepare it.

## What production needs
**Secrets.** Never in the BPMN or in a template: a hidden field is still written into the diagram's XML. In a connector field, `{{secrets.NAME}}`; inside FEEL, between quotes: `= {key: "{{secrets.NAME}}"}`. In 8.10, a reusable **credential** gathers the authentication of a system, and its sensitive fields point to `camunda.secrets.NAME`. The two syntaxes are not interchangeable. A worker takes its secrets from its own application.

**Jobs that repeat.** Delivery is at least once, also for connectors: a job may run again after a crash or a timeout. Make the effect idempotent. For a write, a unique business key; for an external API, an idempotency key if it accepts one; for a notification, decide whether a duplicate is acceptable and say so.

**Failures.** Technical ones are retried and end in an incident. A parallel branch does not isolate an incident: the instance stays open until someone resolves it, so for an optional step turn the failure into a BPMN error and catch it. Business failures are a BPMN error with its boundary event. Expected results ("not creditworthy") are data and a gateway. In a connector, the error expression maps them: `if error.code = "404" then bpmnError("NOT_FOUND", "…") else null`.

**Network.** Camunda's SaaS runtime cannot reach a private network. For an internal system: publish it safely, run your own connector runtime inside (**hybrid mode**, with its own task type in the template), or use a worker, which only opens outgoing connections. Limit your runtime to the connector types it must serve (`CONNECTOR_OUTBOUND_ENABLED`), or it will also take jobs meant for Camunda's. Raise this whenever a system is "internal" and the cluster is SaaS.

**Data.** Bring only the fields you need: result expression in connectors; in workers, fetch only what you use and return only what is new.

## Template on a protocol connector
1. Configure the REST connector on a task and use "Save as Template", or edit its JSON.
2. Hide and fix the method, URL, authentication and result expression. Leave visible only what the modeller knows, with a clear label and validation.
3. Put the fields that define variables **before** the ones that use them, such as the URL.
4. Publish it for the organization, with an owner and a version: a process keeps the version it was given until someone updates it.

## AI agent, within limits
- Default: **AI Agent Sub-process**, an ad-hoc sub-process whose activities are the tools. Each tool can be a connector, a worker, a user task (asking a person) or a call activity.
- The element id is the tool's name and its documentation is what the model reads: say when to use it and when not. Values the model fills in go in `fromAi(toolCall.x, "description")`.
- Give it the fewest tools, **read-only** where possible. "Maximum model calls" is 10 by default: set it on purpose, and set a spending limit at the provider.
- Ask for a structured result (proposal, reasons, sources) and check it with fixed rules before going on.
- **Decisions with legal or financial effect belong to a person**: a user task **after** the sub-process, never a tool that the agent may skip. Also give it a way out: a timer or an error leading to a person.
- Text from outside may carry instructions (prompt injection): it must not be able to trigger anything irreversible. Send the model the minimum personal data, and never secrets.

## Before you finish
Every step has: choice, nearest alternative, secrets, what happens if it runs twice, what happens if it fails, and who maintains it. If you are going to write the worker, read `references/worker.md`.

Sources: https://docs.camunda.io/docs/8.10/components/best-practices/development/connecting-the-workflow-engine-with-your-world/ · https://docs.camunda.io/docs/8.10/components/connectors/custom-built-connectors/build-connector/ · https://docs.camunda.io/docs/8.10/components/connectors/use-connectors/ · https://docs.camunda.io/docs/8.10/components/connectors/use-connectors-in-hybrid-mode/ · https://docs.camunda.io/docs/8.10/components/agentic-orchestration/ai-agents/ · https://docs.camunda.io/docs/8.10/components/agentic-orchestration/ai-usage-guidelines/
