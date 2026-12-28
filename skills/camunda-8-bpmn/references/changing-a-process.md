# Changing an existing process

## Edit, do not rewrite
- Make small edits in the file. Regenerating it loses ids, configuration or drawing without anyone noticing.
- **Do not change ids, names, job types, headers or mappings of what already exists**, unless asked. Migration plans, tests, reports and workers depend on them.
- To insert a task in a flow, keep the old flow with its id and condition and point its `targetRef` to the new task; then add one new flow from the task to the old target. Update `incoming` and `outgoing` on the three elements, the `waypoint`s of the old flow and, if the source is a gateway, check that its `default` is still valid.
- To add a value to a decision, first look at where it goes today: with a default flow, a new value silently takes that path. Extending an existing condition (`=priority = "high" or priority = "critical"`) keeps the flow id.
- If a flow's label no longer describes its condition, keep it if names must not change, and mention it.
- Move as little of the drawing as possible: use a free gap or shift what comes after.

## Check the difference
1. Compare the old and new files (`git diff`): each changed line must answer to something in the request.
2. Lint both. Separate the errors that were already there from yours.
3. Run the new behaviour and at least one path that should not have changed.

## Instances already running
- Deploying creates a new version. Running instances **stay on the old one**: they will not get the change unless they are migrated. Say so when delivering.
- Workers are shared: a job type means the same for all versions. If a task will now need another input or output, use a new job type or keep the worker compatible.
- Timer and message start events of the previous version are cancelled when the new one is deployed.
- For migration plans, use the `camunda-8` skill if it is installed, or the page below.

Sources: https://docs.camunda.io/docs/8.10/components/best-practices/operations/versioning-process-definitions/ · https://docs.camunda.io/docs/8.10/components/concepts/process-instance-migration/ · https://docs.camunda.io/docs/8.10/components/best-practices/modeling/naming-technically-relevant-ids/. The editing steps are advice.
