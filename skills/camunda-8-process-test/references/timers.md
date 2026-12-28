# Testing timers

Never wait for real time: `processTestContext.increaseTime(Duration)` moves the engine's clock. It returns at once, and the timers fire **afterwards**, in the background. Three mistakes come from that.

1. **Moving the clock too early.** If the timer does not exist yet, it will not fire. Assert first that its task is active.
2. **Acting right after moving the clock.** Measured on 8.10.14 with a timer broken to fire on day 5: jump to day 6, correlate the payment, and assert that the timer had not fired. The test was wrongly green in 6 of 8 runs, because the payment arrived before the timer did.
3. **One long jump.** A cycle such as `R2/P5D` fired **once**, not twice, when jumping 12 days at once (observed). Advance one period at a time and assert each one.

## Know when the clock has settled
Run a small extra process whose own timer is due at the destination. Timers fire in due order, so when it has completed, every earlier one has fired. With it, the test above was wrongly green in 0 of 8 runs.

```java
import static io.camunda.process.test.api.CamundaAssert.assertThat;

import io.camunda.client.CamundaClient;
import io.camunda.process.test.api.CamundaProcessTestContext;
import io.camunda.zeebe.model.bpmn.Bpmn;
import java.time.Duration;
import java.util.Map;

/** Moves the clock and waits until every timer due by then has fired. */
final class TestClock {
  private final CamundaClient client;
  private final CamundaProcessTestContext context;

  TestClock(CamundaClient client, CamundaProcessTestContext context) {
    this.client = client;
    this.context = context;
    var probe = Bpmn.createExecutableProcess("clock-probe").startEvent()
        .intermediateCatchEvent("until", e -> e.timerWithDurationExpression("duration(wait)"))
        .endEvent().done();
    client.newDeployResourceCommand().addProcessModel(probe, "clock-probe.bpmn").send().join();
  }

  void advance(Duration duration) {
    var probe = client.newCreateInstanceCommand().bpmnProcessId("clock-probe").latestVersion()
        .variables(Map.of("wait", duration.toString())).send().join();
    assertThat(probe).hasActiveElements("until");
    context.increaseTime(duration);
    assertThat(probe).isCompleted();
  }
}
```

Create it in each test (`new TestClock(client, context)`), because the data is deleted in between. After `advance`, the timer **events** have fired, but the workers behind them may still be busy: use `hasNotActivatedElements` and exact counts on the timer event, and waiting assertions on the tasks after it.

## Pattern for a deadline
```java
var invoice = start("INV-1");                              // asserts that it is waiting
clock.advance(Duration.ofDays(7).minusHours(1));
assertThat(invoice).hasNotActivatedElements("reminder-timer");  // not too early
clock.advance(Duration.ofHours(2));
assertThat(invoice).hasCompletedElement("reminder-timer", 1)    // not too late
    .hasActiveElements("wait-for-payment");                     // and it does not interrupt
```
- "At most N times": advance one or two periods beyond the last one and check that the count has not moved.
- "It does not interrupt": besides still being active, finish the normal path afterwards.
- An interrupting deadline: `hasTerminatedElements("wait-for-payment")` and the end event of that path.
- Keep an hour of margin around each limit: the engine's clock keeps running, and an exact limit gives unstable tests.
- For calendar dates (month end, a weekend), use `setTime(Instant)` before creating the instance.

Source: https://docs.camunda.io/docs/8.10/apis-tools/testing/utilities/. The clock probe and the figures come from our own runs.
