# Changelog

Each skill has its own [semantic version](https://semver.org/) and one git tag per release: `<skill>-v<version>`. Until 2026-12-23 the tags were `<skill>@<framework version>-<revision>`; they still work.

## lombok-v1.1.0 (2026-12-30)

- New reference, `silent-failures.md`: mistakes that compile, usually without a warning, observed by running Lombok 1.18.48. It covers personal data in `toString()` (also in the generated builder's), `@NonNull` on a field with `@Builder` on a constructor, `toBuilder` on the parent only, dependencies that are not `final`, `lombok.config` changes with no effect, `@Delegate` and fluent accessors, with a review checklist.
- Corrected where the docs and Lombok differ or say nothing: `lombok.addLombokGeneratedAnnotation` is already `true` by default, the message of a `@StandardException` built from a cause, and `@Delegate` with a method of your own. For `toString()`, the advice is now to list what is included, not what is excluded.
- Blind evals against 1.0.0: 93.3 % → 100 % on three new cases, in a single run ([results](evals/lombok/resultados.md)). A small gain: it comes from one case. The note about the builder's `toString()` was added afterwards and is not measured.

## likec4-extended-v1.1.0 (2026-12-30)

- New reference, `silent-failures.md`: problems that still end in `✓ Valid` or exit code 0, observed by running LikeC4 1.61.1 and 1.62.0. It covers an invalid config that is ignored as a whole, deployment views and sequence steps that disappear, `validate --file`, `build` and `export` on a broken model, diffs, `safe-delete`, the Model API, the MCP server in Claude Code and the Vite plugin, with a CI step that catches the first three.
- Corrected where the docs and the tool differ: deployment groups with different parents, containers in sequence views, `exclude` and `node_modules`, duplicate view ids in a diff, and `safe-delete --scoped-views`. Notes on what 1.62.0 changes. The base is still LikeC4 1.61.1.
- Blind evals against 1.0.0: 73.7 % → 95 % on three new cases about these failures, and no drop on two earlier cases, in a single run ([results](evals/likec4-extended/resultados.md)). Two notes (group order and `await computedModel()`) were added afterwards and are not measured.

## camunda-8-bpmn-v1.0.0 (2026-12-28)

- First release, checked against Camunda 8.10: executable BPMN diagrams, with BPMN errors against incidents, timers, compensation, messages, variable scopes and changes to processes already running.
- Same score as without a skill and as with the official `camunda-bpmn`: 100 %, on three cases. 19 % fewer tokens than the official one, in a single run ([results](evals/camunda-8-bpmn/resultados.md)).

## camunda-8-feel-v1.0.0 (2026-12-28)

- First release, checked against Camunda 8.10: FEEL expressions, with what `null` does in each place, missing data, lists, contexts and dates.
- Same score as without a skill and as with the official `camunda-feel`: 100 %, on two cases. 12 % fewer tokens than the official one, in a single run ([results](evals/camunda-8-feel/resultados.md)).

## camunda-8-process-test-v1.0.0 (2026-12-28)

- First release, checked against Camunda 8.10: Camunda Process Test in Java or JSON, with timers that do not give false greens and a way to prove that the tests fail when they should.
- Same score as without a skill and as with the official `camunda-process-test`: 100 %, on two cases. 11 % fewer tokens than the official one, in a single run ([results](evals/camunda-8-process-test/resultados.md)). The clock probe for JSON cases was added afterwards and is not measured.

## camunda-8-development-v1.0.0 (2026-12-28)

- First release, checked against Camunda 8.10: choosing between a built-in connector, a template, an SDK connector, a job worker and an AI agent, and what each one needs in production.
- Same score as without a skill and as with the official `camunda-development`: 100 %, on one case scored blind. 6 % fewer tokens than the official one, in a single run ([results](evals/camunda-8-development/resultados.md)). Two notes were added afterwards and are not measured.

## git-conventions-v1.0.0 (2026-12-23)

- New version numbers, described at the top of this file. Same instructions and references as `git-conventions@1.0.0-1`.

## archunit-v1.0.0 (2026-12-23)

- New version numbers, described at the top of this file. Same instructions and references as `archunit@1.5.1-2`, checked against ArchUnit 1.5.1.

## lombok-v1.0.0 (2026-12-23)

- New version numbers, described at the top of this file. Same instructions and references as `lombok@1.18.48-2`, checked against Lombok 1.18.48.

## likec4-extended-v1.0.0 (2026-12-23)

- New version numbers, described at the top of this file. Same instructions and references as `likec4-extended@1.61.1-2`, checked against LikeC4 1.61.1.

## camunda-8-v1.0.0 (2026-12-23)

- New version numbers, described at the top of this file. Same instructions and references as `camunda-8-10@8.10-2`, checked against Camunda 8.10.
- Renamed from `camunda-8-10`: names carry at most the major version, so the next Camunda 8 minors will update this skill instead of adding another one.

## git-conventions@1.0.0-1 (2026-12-23)

- First release: commit messages, branch names and pull requests that follow the rules of each repository, with Conventional Commits 1.0.0 as the default. It does not add assistant signatures to commits or pull requests. Partly adapted from `github/awesome-copilot` (MIT).
- Evals on four prepared repositories, three runs each, checked by a script and not blind: 92.4 % without the skill, 100 % with it. Almost all the gain is in the repository without rules ([results](evals/git-conventions/resultados.md)).

## archunit@1.5.1-2 (2026-12-22)

- Renamed from `archunit-forja`. The repository moved from `java-cadabra/forja` to `agent-paradise/skills`. The instructions and references are the same.

## lombok@1.18.48-2 (2026-12-22)

- Renamed from `lombok-forja`. The repository moved from `java-cadabra/forja` to `agent-paradise/skills`. The instructions and references are the same.

## likec4-extended@1.61.1-2 (2026-12-22)

- Renamed from `likec4-forja`. The repository moved from `java-cadabra/forja` to `agent-paradise/skills`. The instructions and references are the same.

## camunda-8-10@8.10-2 (2026-12-22)

- Renamed from `camunda-forja`. The repository moved from `java-cadabra/forja` to `agent-paradise/skills`. The instructions and references are the same.

## camunda-forja@8.10-1 (2026-12-13)

- First release, for Camunda 8.10: a short skill with only the topics where answers failed (job leasing, Spring Boot starter upgrade, process instance migration, centralized secrets, one Camunda Process Test assertion). The official Camunda skills (`camunda/skills` at commit `95b1455`) were measured first and did not improve the answers, so they are not included.
- Blind evals: 71.4 % without the skill, 94.3 % with it on five cases it had not seen. One case scored lower with the skill, 86 % against 93 % ([results](evals/camunda-8/resultados.md)).
- License: CC BY-SA 4.0, unlike the other skills, because it adapts CC BY-SA 3.0 documentation.

## archunit-forja@1.5.1-1 (2026-12-12)

- First release, for ArchUnit 1.5.x (current 1.5.1). There is no official ArchUnit skill: forged from scratch from the official user guide (JUnit 6/5/4 artifacts, import and cache, `junit.testFilter`, package identifiers, architectures and slices, frozen rules and their store, missing classes, `archunit.properties`).
- Blind evals: 81.6 % without the skill, 93.0 % with it on five cases written after the first measurement (95.0 % vs 83.3 % on all twelve measuring cases), no case worse ([results](evals/archunit/resultados.md)).

## likec4-forja@1.61.1-1 (2026-12-12)

- First release, for LikeC4 1.61.1: the official `likec4-dsl` skill from `likec4/likec4` at `v1.61.1` (commit `2339a2b`), unchanged, plus the forja layer (dynamic views, deployment, multi-file models and projects, CLI and CI, extend, metadata and diffs).
- Blind evals: official skill alone 36.8 %, with the forja layer 100 % on five cases it had not seen; the combined skill scores the same as both skills installed side by side ([results](evals/likec4-extended/resultados.md)).

## lombok-forja@1.18.48-1 (2026-12-12)

- First release, for Project Lombok 1.18.x (current 1.18.48). There is no official Lombok skill: forged from scratch from the official documentation.
- Blind evals: 89.0 % without the skill, 97.3 % with it, on cases it had not seen ([results](evals/lombok/resultados.md)).
