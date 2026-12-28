# Lists, contexts and dates

Results without a link were observed by running FEEL Scala 1.22.1, the engine of Camunda 8.10.

## Lists
- **Empty list**: `count([])` is 0, but `sum([])`, `min([])`, `max([])` and `mean([])` are `null`. For a total: `get or else(sum(items.price), 0)`.
- **One `null` spoils the total**: `sum([5, null])` and `max([5, null])` are `null`. Filter first: `sum(items.price[item != null])`. Wrapping the total in `get or else(…, 0)` would hide the problem and return 0.
- **Indexes** start at 1; `[-1]` is the last one. Out of range gives `null`.
- **Filter by field**: inside the brackets, a bare name is looked up in the element and, **if the element does not have it, in the process variables**. With a variable `num` = 3, `[{a:1},{b:2}][num = 3]` returns both. If a field can be missing, or shares its name with a variable, write `item.num`.
- To compare a field with a variable of the same name, rename the variable: `{wanted: status, r: orders[item.status = wanted]}.r`.
- `list[price != 5]` also keeps the elements without a price; `list[price > 5]` drops them.
- `every … satisfies` gives `null` if some comparison is `null` and none is false. `[]` gives `true`; `some` on `[]` gives `false`.
- **`1..0` counts down**: `for i in 1..count(x) return i` runs twice with an empty list. Iterate over the list itself.
- **Group**, in order of appearance: `for c in distinct values(items.category) return {category: c, total: sum(items[item.category = c].price)}`.
- **First element with the maximum**: `{top: max(items.price), r: items[item.price = top][1]}.r`. With no items it gives `null`.
- **Sort**: `sort(items, function(a, b) a.price < b.price)`. A `null` among the values makes it all `null`.
- `string join` needs texts: numbers must go through `string()`. It skips `null`.
- `split` takes a regular expression: a dot is `"\."` and a bar, `"\|"`.

## Contexts
- `context merge([defaults, own])`: the last one wins. If one of them is `null`, the result is `null`: `context merge([defaults, get or else(own, {})])`.
- A `null` **inside** the last one also wins and erases the default. If that is not wanted: `context(get entries(own)[item.value != null])`.

## Dates
- Variables arrive as text: `date(x)`, `date and time(x)`. An impossible date (`"2026-02-31"`) gives `null`.
- Subtracting two dates gives a duration in days. Compare it with days: `date(b) - date(a) > duration("P30D")`. Against `duration("P1M")` it is `null`: months and days do not compare.
- Adding a month adjusts the day: `2026-01-31` plus `P1M` is `2026-02-28`. Adding `P1M` twice is not the same as `P2M` (28 March against 31 March).
- Month end: `last day of month(date(x))`; it takes a date, not text.
- Weekday: `date(x).weekday`, from 1 (Monday) to 7. To move a weekend back to Friday: `{d: date(x), r: if d.weekday > 5 then d - duration("P1D") * (d.weekday - 5) else d}.r`.
- **Zone against no zone**: subtracting a date-time with a time zone and one without gives `null`.
- **Clock changes**: on a date-time with a zone, `+ duration("P1D")` adds 24 hours, so it can land one hour off. To keep the local time, add to the date and set the time again: `date and time(date(x) + duration("P1D"), time("10:00:00@Europe/Madrid"))`.
- `now()` uses the cluster's time zone, and stored in a variable it carries the zone in brackets, which some parsers reject. To store it: `date and time(now(), "Z")`.

Sources: https://docs.camunda.io/docs/8.10/components/modeler/feel/language-guide/feel-list-expressions/ · https://docs.camunda.io/docs/8.10/components/modeler/feel/language-guide/feel-temporal-expressions/ · https://docs.camunda.io/docs/8.10/components/modeler/feel/builtin-functions/feel-built-in-functions-list/ · https://docs.camunda.io/docs/8.10/components/modeler/feel/builtin-functions/feel-built-in-functions-context/ · https://docs.camunda.io/docs/8.10/components/modeler/feel/builtin-functions/feel-built-in-functions-temporal/
