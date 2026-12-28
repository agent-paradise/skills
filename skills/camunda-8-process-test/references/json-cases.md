# JSON test cases

Files in `src/test/resources/test-cases/`, and one JUnit class that runs them all (it also needs `junit-jupiter-params`, included in `junit-jupiter`):

```java
@CamundaProcessTest
@TestDeployment(resources = "my-process.bpmn")
class MyProcessTest {
  private TestCaseRunner runner;

  @ParameterizedTest(name = "{0}")
  @TestCaseSource
  void passes(TestCase testCase, String fileName) {
    runner.run(testCase);
  }
}
```
`TestCase`, `TestCaseRunner` and `TestCaseSource` are in `io.camunda.process.test.api.testCases`.

```json
{
  "$schema": "https://camunda.com/json-schema/cpt-test-cases/8.10/schema.json",
  "testCases": [
    { "name": "An order that is not paid in 3 days is cancelled", "instructions": [
      { "type": "MOCK_JOB_WORKER_COMPLETE_JOB", "jobType": "cancel-order" },
      { "type": "CREATE_PROCESS_INSTANCE", "processDefinitionSelector": { "processDefinitionId": "order" }, "variables": { "orderId": "O-1" } },
      { "type": "ASSERT_PROCESS_INSTANCE_MESSAGE_SUBSCRIPTION", "processInstanceSelector": { "processDefinitionId": "order" }, "messageSelector": { "messageName": "paid", "correlationKey": "O-1" }, "state": "IS_WAITING" },
      { "type": "INCREASE_TIME", "duration": "P2DT23H" },
      { "type": "ASSERT_ELEMENT_INSTANCES", "processInstanceSelector": { "processDefinitionId": "order" }, "elementSelectors": [{ "elementId": "deadline" }], "state": "IS_NOT_ACTIVATED" },
      { "type": "INCREASE_TIME", "duration": "PT2H" },
      { "type": "ASSERT_PROCESS_INSTANCE", "processInstanceSelector": { "processDefinitionId": "order" }, "state": "IS_COMPLETED" },
      { "type": "ASSERT_ELEMENT_INSTANCES", "processInstanceSelector": { "processDefinitionId": "order" }, "elementSelectors": [{ "elementId": "cancel-order" }], "state": "IS_COMPLETED" }
    ] }
  ]
}
```

## Instructions
`*` = required. Every `ASSERT_*` about an instance also needs `processInstanceSelector`.

| Type | Properties |
|---|---|
| `CREATE_PROCESS_INSTANCE` | `processDefinitionSelector`*, `variables` |
| `MOCK_JOB_WORKER_COMPLETE_JOB` | `jobType`*, `variables` |
| `MOCK_JOB_WORKER_THROW_BPMN_ERROR` | `jobType`*, `errorCode`*, `variables` |
| `COMPLETE_JOB`, `THROW_BPMN_ERROR_FROM_JOB` | `jobSelector`*, `variables`; the second, also `errorCode`* |
| `COMPLETE_USER_TASK` | `userTaskSelector`*, `variables` |
| `MOCK_CHILD_PROCESS`, `MOCK_DMN_DECISION` | `processDefinitionId`* or `decisionDefinitionId`*, `variables` |
| `CORRELATE_MESSAGE`, `PUBLISH_MESSAGE` | `name`*, `correlationKey`, `variables`; the second, also `timeToLive` in ms |
| `INCREASE_TIME`, `SET_TIME` | `duration`*, `time`* |
| `RESOLVE_INCIDENT`, `UPDATE_VARIABLES` | `incidentSelector`*; `processInstanceSelector`*, `variables`* |
| `ASSERT_PROCESS_INSTANCE` | `state`: `IS_ACTIVE`, `IS_COMPLETED`, `IS_CREATED`, `IS_TERMINATED`; `hasActiveIncidents` |
| `ASSERT_ELEMENT_INSTANCES` | `elementSelectors`*, `state`*: `IS_ACTIVE`, `IS_COMPLETED`, `IS_TERMINATED`, `IS_NOT_ACTIVE`, `IS_NOT_ACTIVATED`, `IS_ACTIVE_EXACTLY`, `IS_COMPLETED_IN_ORDER` |
| `ASSERT_ELEMENT_INSTANCE` | `elementSelector`*, `state`*, `amount` (exact, 1 by default) |
| `ASSERT_VARIABLES` | `variables`; with `elementSelector`, the local ones of that element |
| `ASSERT_VARIABLE` | `variableName`*, `satisfiesExpression` (FEEL) |
| `ASSERT_USER_TASK` | `userTaskSelector`*, `state`, `candidateGroups`, `assignee`, `priority` |
| `ASSERT_PROCESS_INSTANCE_MESSAGE_SUBSCRIPTION` | `messageSelector`*, `state`*: `IS_WAITING`, `IS_NOT_WAITING`, `IS_CORRELATED` |

Selectors: `{ "elementId": … }` or `elementName`; jobs, `{ "jobType": … }`; user tasks, `{ "elementId": … }` or `taskName`.

- The data a worker receives through an input mapping: `ASSERT_VARIABLES` with the task as `elementSelector`.
- A `null` as an expected value made the file invalid (observed): use `ASSERT_VARIABLE` with `"satisfiesExpression": "x = null"`.
- `candidateGroups` checks that those groups are there, not that there are no others (observed): a group added by mistake goes unnoticed.
- With an instance selector by process id, use one instance per test case.

## Clock probe
`INCREASE_TIME` returns before the timers fire, so "it has not expired yet" can pass by luck (the figures are in `timers.md`). Add this process as `src/test/resources/clock-probe.bpmn` and deploy both: `@TestDeployment(resources = {"my-process.bpmn", "clock-probe.bpmn"})`.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<bpmn:definitions xmlns:bpmn="http://www.omg.org/spec/BPMN/20100524/MODEL" id="Definitions_probe" targetNamespace="http://bpmn.io/schema/bpmn">
  <bpmn:process id="clock-probe" isExecutable="true">
    <bpmn:startEvent id="start" />
    <bpmn:intermediateCatchEvent id="until">
      <bpmn:timerEventDefinition><bpmn:timeDuration>=duration(wait)</bpmn:timeDuration></bpmn:timerEventDefinition>
    </bpmn:intermediateCatchEvent>
    <bpmn:endEvent id="end" />
    <bpmn:sequenceFlow id="f1" sourceRef="start" targetRef="until" />
    <bpmn:sequenceFlow id="f2" sourceRef="until" targetRef="end" />
  </bpmn:process>
</bpmn:definitions>
```

Each jump becomes four instructions, with the same duration in the first and the third:

```json
{ "type": "CREATE_PROCESS_INSTANCE", "processDefinitionSelector": { "processDefinitionId": "clock-probe" }, "variables": { "wait": "P2DT23H" } },
{ "type": "ASSERT_ELEMENT_INSTANCES", "processInstanceSelector": { "processDefinitionId": "clock-probe" }, "elementSelectors": [{ "elementId": "until" }], "state": "IS_ACTIVE" },
{ "type": "INCREASE_TIME", "duration": "P2DT23H" },
{ "type": "ASSERT_PROCESS_INSTANCE", "processInstanceSelector": { "processDefinitionId": "clock-probe" }, "state": "IS_COMPLETED" }
```

The selector takes the first instance it finds, so use the probe **once per test case**, for the jump whose "not yet" matters.

Source: https://docs.camunda.io/docs/8.10/apis-tools/testing/json-test-cases/
