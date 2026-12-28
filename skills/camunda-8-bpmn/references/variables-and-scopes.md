# Variables and scopes

- By default, everything a job, message or form returns is merged into the process instance. With one or more **output mappings**, only the mapped variables get out.
- An **input mapping** creates a local variable. If the worker later returns a variable with that same name and there is no output mapping, it updates the local copy, which is lost when the task ends. Nothing fails: the next task sees the old value.
- A source path that does not exist gives `null`, not an error. Mappings run in order, and each one sees the previous ones.
- Parallel branches that write the same variable overwrite each other. Give each its own name.

## Multi-instance
```xml
<bpmn:multiInstanceLoopCharacteristics>
  <bpmn:extensionElements>
    <zeebe:loopCharacteristics inputCollection="=items" inputElement="item"
        outputCollection="results" outputElement="=result" />
  </bpmn:extensionElements>
</bpmn:multiInstanceLoopCharacteristics>
```
- Parallel by default; `isSequential="true"` for one at a time.
- `outputElement` such as `=result` makes `result` local to each instance, and `results` keeps the order of the input. If the worker does not return `result`, its place is `null`.
- Any **other** variable the worker returns goes to the process and the instances overwrite it: map it or leave it out.
- An empty collection skips the activity and gives `[]`. A `null` one is an incident.
- An interrupting boundary event ends all the instances, and the partial results are lost.
- `completionCondition` ends it early: `=numberOfCompletedInstances / numberOfInstances >= 0.5`.
- With a parallel multi-instance **call activity**, always add an output mapping from the child's variable to the one in `outputElement`. Otherwise the children mix up their results.

## Call activities
- Without `bindingType`, the called process is the **latest** deployed at that moment, even for old instances. Use `deployment` if both are deployed together and must match.
- By default, the child receives all the variables and returns all of its own. To return only some, define output mappings and leave `propagateAllChildVariables` as it is: set to `false` without mappings, it returns nothing.
- The child starts at its **none start event**; its other start events are ignored.

Sources: https://docs.camunda.io/docs/8.10/components/concepts/variables/ · https://docs.camunda.io/docs/8.10/components/modeler/bpmn/multi-instance/ · https://docs.camunda.io/docs/8.10/components/modeler/bpmn/call-activities/ · https://docs.camunda.io/docs/8.10/components/best-practices/modeling/choosing-the-resource-binding-type/
