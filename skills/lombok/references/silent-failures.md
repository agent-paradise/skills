# Lombok: what goes wrong without an error

Behaviour **observed by running** Lombok 1.18.48 with JDK 25 (2026-12-30), not taken from the docs unless a line says so. In the main cases the code compiles, usually without a warning. Read it when you review Lombok code, when a value is `null`, `0` or missing at run time, when a log shows data it should not, or when a `lombok.config` change "does nothing".

## Contents
1. [Review checklist](#review-checklist)
2. [Personal data in toString()](#personal-data-in-tostring)
3. [Constructors and @NonNull](#constructors-and-nonnull)
4. [Builders](#builders)
5. [Equality and immutability](#equality-and-immutability)
6. [lombok.config that has no effect](#lombokconfig-that-has-no-effect)
7. [Delegation and accessors](#delegation-and-accessors)
8. [Where the docs and 1.18.48 differ](#where-the-docs-and-11848-differ)

## Review checklist

| Look for | What happens, with no error |
|---|---|
| `@ToString`/`@Data` on a class with personal data or secrets | Every field is printed, also the ones added later. A generated builder prints them all too |
| `@NonNull` on a **field**, `@Builder` on a hand-written **constructor** | `build()` accepts `null` |
| `@SuperBuilder(toBuilder = true)` on the parent only | `child.toBuilder().build()` returns a **parent** |
| `@RequiredArgsConstructor` and a dependency that is not `final` | It is left out of the constructor and stays `null` |
| Two neighbouring fields of the same type, reordered | The generated constructor swaps them; callers still compile |
| `@Value` with a mutable collection | `getXs().add(...)` changes the "immutable" object |
| `lombok.config` edited | Nothing is recompiled until a clean build |
| `Unknown key '...'` in the build output | The key is ignored and the build passes |

## Personal data in toString()

`toString()` output ends up in logs. With `exclude` or `@ToString.Exclude`, a field added later **is printed until somebody notices**. For classes with personal data or secrets, use the allow-list instead:

```java
@ToString(onlyExplicitlyIncluded = true)
public class CustomerEntity {
    @ToString.Include private String id;
    @ToString.Include private CustomerStatus status;
    private String email;   // not printed
}
```

When you review or fix this, check all of these, not only the class you were shown:
- **Classes that contain the first one**: `toString()` of the outer object calls the inner one.
- **`@Data` and `@Value`** generate `toString()` too. Add `@ToString(onlyExplicitlyIncluded = true)` next to them.
- **The generated builder has its own `toString()`**, which prints every value set so far and ignores `onlyExplicitlyIncluded`, also as a config key: `T.TBuilder(id=1, dni=SECRET)`. The same with `@SuperBuilder`. Do not log builders; if one may be logged, declare the builder class and write its `toString()`, and Lombok keeps yours.
- **Records**: their own `toString()` prints every component. `@ToString` does not work there (`@ToString is only supported on a class or enum.`), so write `toString()` by hand.
- **Logs and exception messages that write the value directly**, such as `log.debug("Variables: {}", variables)` or `"Invalid email: " + email`. Fixing `toString()` does not touch them.

Do not advise trusting an `exclude` list just because it covers today's fields. This is design advice, not a Lombok rule.

## Constructors and @NonNull

- **A dependency without `final`** (or `@NonNull`) is not a parameter of `@RequiredArgsConstructor`. Spring starts, and the first call fails with a `NullPointerException`.
- **Field order is constructor order.** Reordering two `String` fields changes the meaning of every `new Contact("Ana", "600...")` without an error. Prefer a builder when neighbours share a type.
- **`@NonNull` on a field only affects code that Lombok generates.** A constructor written by hand does not check it, nor does a `@Builder` placed on that constructor. Put `@NonNull` on the **constructor parameter**:

```java
@NonNull private final String name;            // not checked by the constructor below

@Builder
private Pet(@NonNull String name) {            // checked: "name is marked non-null but is null"
    this.name = name;
}
```

- `@NonNull` accepts `""` and does nothing on a primitive (this one warns).

## Builders

- **`toBuilder = true` must match in the whole `@SuperBuilder` hierarchy, but only one of the two mistakes is an error:**

| `toBuilder = true` on | Result |
|---|---|
| Child only | `method does not override or implement a method from a supertype` |
| **Parent only** | Compiles. `child.toBuilder().build()` returns a **parent** and loses the child's fields |

- **`@Builder` on the class does not run a validating constructor**; put it on that constructor.
- **`@Singular` on names that are not English** may produce a wrong name instead of an error: `observaciones` gives `observacione(..)` and `meses` gives `mese(..)`. Always write `@Singular("observacion")`, or set `lombok.singular.auto = false`.

## Equality and immutability

- **A `@Data` object changed while it is in a `HashSet`** (or used as a `HashMap` key) is no longer found: `set.contains(x)` is `false`. For entities, compare by id with `onlyExplicitlyIncluded = true`.
- **`@Value` makes the field `final`, not its content.** Pass `List.copyOf(...)`, or use a builder with `@Singular`, whose lists cannot be modified.

## lombok.config that has no effect

Check in this order:
1. **Clean build.** Maven does not recompile when only `lombok.config` changes: a forbidden `@Data` still gave `BUILD SUCCESS` until `./mvnw clean compile`.
2. **`Unknown key 'lombok.data.flagUsag' (…/lombok.config:2)`** in the output: a typo. It is only a message; the build passes.
3. **Another file closer to the source**, which wins. See what applies to one path:

```shell
java -jar lombok.jar config src/main/java/com/example/domain
java -jar lombok.jar config -g --verbose     # every key this version knows, with its default
```

## Delegation and accessors

- **`@Delegate` does not route internal calls through you.** With your own `add` on a delegated `List`, `addAll` goes straight to the inner list and skips your `add`.
- **`@Accessors(fluent = true)` hides the property from bean-based libraries.** Jackson 3 writes `{}` for such a class. Adding `@Jacksonized` fixes it for Jackson; check the other libraries that read the object.
- **`@Setter` on the class skips a setter silently** if you wrote another one with the same name and parameter count, such as `setDate(String)`. On the field it warns. Mark yours with `@Tolerate`.

## Where the docs and 1.18.48 differ

| Topic | The docs | Observed in 1.18.48 |
|---|---|---|
| `@StandardException`, constructor with only a cause | Contradict themselves about the message | The message **is** the cause's message (`disk`). `new RuntimeException(cause)` gives `java.io.IOException: disk` |
| `@Delegate` and a method you wrote | Duplicate-method error unless you use `excludes` | With the **same signature**, yours wins and it compiles. Keep `excludes` anyway: it is the documented way |
| `lombok.addLombokGeneratedAnnotation` | No default given | `true`: `@lombok.Generated` is already added, and JaCoCo skips that code |

These are observations of one version. If the code depends on one of them, check it with delombok or a test.
