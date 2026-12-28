# A job worker that can run twice

With the Camunda Spring Boot Starter. The key is a business identifier that is `UNIQUE` in the database, not a check in memory.

```java
import io.camunda.client.annotation.JobWorker;
import io.camunda.client.annotation.Variable;
import io.camunda.client.exception.CamundaError;
import java.util.Map;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Component;

@Component
public class ReserveSeatWorker {
  private final JdbcClient db;

  public ReserveSeatWorker(JdbcClient db) {
    this.db = db;
  }

  @JobWorker(type = "reserve-seat")
  public Map<String, Object> reserve(@Variable String bookingId, @Variable int seat) {
    if (seat < 1) {
      throw CamundaError.bpmnError("INVALID_SEAT", "There is no seat " + seat);
    }
    db.sql("INSERT INTO reservation (booking_id, seat) VALUES (?, ?) ON CONFLICT (booking_id) DO NOTHING")
        .params(bookingId, seat).update();
    long id = db.sql("SELECT id FROM reservation WHERE booking_id = ?").param(bookingId).query(Long.class).single();
    return Map.of("reservationId", id);
  }
}
```

- `ON CONFLICT` is PostgreSQL. With `UNIQUE (booking_id)`, a repeated job finds the row and completes with **the same result**.
- **The class and the method must be `public`.** Without it, the worker registers and the job is never completed, with no clear warning (observed with the starter 8.10.14).
- There is no transaction that covers your database and the engine: the data is saved first and the job is completed afterwards. That gap is why the job can repeat.
- The job is completed when the method returns, so finish the work inside it. If you complete it yourself, use `autoComplete = false`.
- `@Variable` parameters also limit what is fetched. Return only the new variables.
- `CamundaError.bpmnError` for what the process handles, and `CamundaError.jobError`, with its retries and wait, for a controlled failure. Any other exception uses up a retry, with no wait by default.
- The job timeout must exceed the slowest run, or another worker will start the same job.
- Keep the rules in a class of their own, tested without Camunda; the worker only translates variables. If the rules change, store with the data which version produced it.
- Keep the workers of one process in one application, together with its `.bpmn`.

Sources: https://docs.camunda.io/docs/8.10/components/best-practices/development/writing-good-workers/ · https://docs.camunda.io/docs/8.10/components/best-practices/development/dealing-with-problems-and-exceptions/ · https://docs.camunda.io/docs/8.10/apis-tools/camunda-spring-boot-starter/configuration/
