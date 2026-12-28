# Errors, timers, compensation and messages

## BPMN errors
- The code thrown by the worker is matched against `errorCode` in the nearest scope: boundary events of the task and error event subprocesses, then the parent scope, up to the calling process. Error catch events always interrupt.
- A catch event needs a **static** code. With no `errorRef`, it catches **all** codes; a specific one in the same scope wins over it. Two with the same code in one scope are not allowed.
- **Nobody catches it → incident** on the task. Resolving it ignores the error and makes the job available again.
- Therefore, "other codes must stop for support" is met by **not** adding a catch-all.

### An incident does not stop the clock
A boundary timer on the task keeps running while the task has an incident. **Observed on 8.10.14**: an uncaught error left an incident, and at the deadline the timer interrupted the task and took the timeout path.

If the timeout must not apply to a failed task, the options are:

| Option | What you pay |
|---|---|
| Leave it, and tell the user | After the deadline, the timeout path runs even if support is still looking |
| Catch-all boundary event leading to an error end event with a code nobody catches | The task ends, so its timer goes away, and an incident is left at the end event. That incident **cannot be resolved**: support has to move the token with process instance modification |

When the request says both "wait at most X" and "unknown errors must wait for support", these rules clash. Choose one and say so.

## Timers
| You want | Use |
|---|---|
| Give up after a time | Interrupting boundary event, `timeDuration` |
| Warn once and keep waiting | Non-interrupting (`cancelActivity="false"`), `timeDuration` |
| Remind every day, up to 3 times | Non-interrupting, `timeCycle` `R3/P1D` |
| Wait for whichever comes first | Event-based gateway followed by catch events (timer, message, signal) |

- `PT10M` is ten minutes; `P10M` is ten **months**.
- An interrupting boundary event accepts a duration or a date, not a cycle. A cycle without a number (`R/P1D`) repeats until the task ends.
- Boundary timer expressions are evaluated when the task is entered: changing the variable later does not move the deadline. In a timer **start** event, they are evaluated on deployment.
- Timers may fire late, never early. A zero or negative duration, or a past date, fires at once.
- The branch of a non-interrupting event needs its own end event. It must not join the main flow.
- **Interrupting a task does not undo what its worker already did.** If a charge may have gone through when the timeout fires, compensation will not refund it, because the task never completed. Point it out.

## Compensation
1. On the task to undo: a boundary event with `compensateEventDefinition`, joined to the handler by an **association** (`associationDirection="One"`), never a sequence flow.
2. The handler has `isForCompensation="true"` and no sequence flows.
3. An intermediate throw event (or end event) with `compensateEventDefinition` starts it, and waits for all the handlers to finish.

- Only **completed** activities are compensated, so there is no need for gateways asking what was done. Active and interrupted ones are skipped.
- All handlers start **at once, in no order**. If the order matters, chain several throw events with `activityRef`; each referenced activity must be in the same scope as its throw event.
- Inside an embedded subprocess, a throw event reaches only that subprocess. In an **event subprocess**, it reaches the scope that contains it.
- It does not go into called processes: attach the handler to the call activity.
- Multi-instance: the handler runs **once**, and only if all the instances completed.

## Several failures, one ending
Lead every boundary event to one exclusive gateway, then to a single compensation throw event and a single notification. To record the reason, put an output mapping on each boundary event: `source` `="PAYMENT_DENIED"`, `target` `reason`. When a failure can come from many tasks, use an error event subprocess.

## Messages
- Catching needs a `bpmn:message` with a name and `zeebe:subscription correlationKey="=…"`. Only message start events go without a key.
- The key is evaluated on entering the event and must be a string or a number: `null` is an incident.
- To add a timeout or a reminder to the wait, use a receive task, which accepts boundary events.
- From 8.10, the correlation key of a boundary message event is evaluated in the scope of the activity, so it sees its input mappings.

Sources: https://docs.camunda.io/docs/8.10/components/modeler/bpmn/error-events/ · https://docs.camunda.io/docs/8.10/components/modeler/bpmn/timer-events/ · https://docs.camunda.io/docs/8.10/components/modeler/bpmn/compensation-events/ · https://docs.camunda.io/docs/8.10/components/modeler/bpmn/compensation-handler/ · https://docs.camunda.io/docs/8.10/components/modeler/bpmn/message-events/ · https://docs.camunda.io/docs/8.10/components/concepts/incidents/
