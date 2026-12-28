---
name: camunda-8-process-test
description: "Write, fix or review automated tests of BPMN processes with Camunda Process Test (CPT) for Camunda 8.10, in Java, Spring Boot or JSON test cases. Covers timers and the test clock, mocked job workers, messages, user tasks, child processes, and proving that a test fails when the process is broken. Use it when testing a .bpmn, when a process test is flaky or passes when it should not, or when replacing Zeebe Process Test. Not for unit tests of worker code alone."
license: "CC BY-SA 4.0 (see LICENSE); adapted from the Camunda 8 documentation, CC BY-SA 3.0 (see NOTICE.md)"
paths: ["**/test-cases/*.json", "**/*ProcessTest.java", "**/camunda-container-runtime.properties"]
metadata:
  version: "1.0.0"
  framework-version: "8.10"
---

# Camunda Process Test 8.10

A green process test proves little by itself: the usual failure is a test that **stays green when the process is broken**. This skill is about avoiding that.

## How to work
1. Turn the request into a list of rules. For each one, note which change in the `.bpmn` would break it: another duration, another condition, another correlation key, a missing task.
2. Write the fewest scenarios that catch all those changes, and follow the "What catches what" table.
3. If there are timers, read `references/timers.md` **before** writing. For JSON test cases, read `references/json-cases.md`.
4. Run the tests, and then prove them (last section).

## Setup
| Project | Artifact (`io.camunda`, scope `test`) | Class annotation |
|---|---|---|
| Plain Java | `camunda-process-test-java` | `@CamundaProcessTest` |
| Spring Boot 4 | `camunda-process-test-spring` | `@SpringBootTest` + `@CamundaSpringProcessTest` |
| Spring Boot 3 | `camunda-process-test-spring-boot-3` | the same |

- Docker must be running. The version of the artifact decides the version of Camunda. Zeebe Process Test no longer exists in 8.10.
- Fields `CamundaClient`, `CamundaProcessTestContext` and `TestCaseRunner` are injected (with `@Autowired` in Spring). `@TestDeployment(resources = "x.bpmn")` deploys from the classpath, where `src/main/resources` already is: do not copy the file.
- In Spring, to use mocks instead of the real workers: `camunda.client.worker.defaults.enabled=false`.
- Several classes: a shared runtime starts Camunda once. `runtimeMode=shared` in `src/test/resources/camunda-container-runtime.properties`, or `camunda.process-test.runtime-mode: shared` in Spring. Data is deleted between tests.

## What catches what
| Rule | Weak check | Check that catches it |
|---|---|---|
| A step happens | `isCompleted()` | `hasCompletedElements("step", "expected-end")` |
| A step does not happen | nothing | `isCompleted()` first, then `hasNotActivatedElements("step")` |
| How many times | `hasCompletedElements` | `hasCompletedElement("step", 2)`, the exact number |
| A limit (more than 200) | 50 and 1000 | exactly 200, and 200.01 |
| A deadline (15 days) | jumping 20 days | still waiting just before, done just after |
| Message for *this* case | one instance, all ids alike | a different value in every variable, `isWaitingForMessage("name", "key")`, or two instances |
| Data sent to a worker | process variables | the mock's `getActivatedJobs()`, or `hasLocalVariable(byId("task"), …)` |
| Who does a user task | completing it | `assertThatUserTask(byElementId("t")).hasCandidateGroup("g")` |

## Traps
- Assertions wait up to 10 s, but **`hasNotActivatedElements` does not wait**: before it, assert something that proves the process has already gone past that point.
- **Mock every job type the path uses.** Without a mock, the job waits and the test fails 10 s later with "should be completed but was active".
- Register one mock per job type and test. With two for the same type, the first one kept the job (observed): for different answers per call, use `withHandler` or `completeJob`.
- **Messages**: `newCorrelateMessageCommand` fails if nobody is waiting, so it is the safer choice. `newPublishMessageCommand` with no time to live is lost without an error. In both cases, assert `isWaitingForMessage` first.
- `completeJob` and `completeUserTask` wait for the job or task to exist, and fail if it never does.
- Identify elements by **id**: names change more often.
- Errors: `thenThrowBpmnError("CODE")`. Check the path taken and that the normal one was not.

## Prove the tests
Coverage says which elements were visited, not whether anyone checked them. So:
1. Copy the project to a temporary folder. **Never break the user's `.bpmn`.**
2. In the copy, break one rule at a time in the `.bpmn`: a shorter and a longer duration, `>` for `>=`, another correlation key, one more and one fewer repetition, a task removed, a swapped error code.
3. The tests must fail each time. If they stay green, a check is missing.
4. Run the good version twice in a row, to detect unstable tests.

Report which breaks you tried, and which ones no test catches.

Sources: https://docs.camunda.io/docs/8.10/apis-tools/testing/getting-started/ · https://docs.camunda.io/docs/8.10/apis-tools/testing/assertions/ · https://docs.camunda.io/docs/8.10/apis-tools/testing/utilities/ · https://docs.camunda.io/docs/8.10/apis-tools/testing/configuration/
