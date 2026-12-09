# Exploration Workflows

* [Operating procedure](./operating-procedure.md) - The seven-stage procedure with an exit condition per stage.
* [Initial repository discovery](./initial-repository-discovery.md) - Learn the shape of a repo from metadata before reading implementation.
* [Understanding an unfamiliar project](./understanding-unfamiliar-project.md) - Walk outward from entry points through signatures and call edges.
* [Investigating a feature](./investigating-a-feature.md) - Locate and understand the functions implementing a named feature.
* [Debugging a defect](./debugging-a-defect.md) - Go from symptom to faulty function along the code path.
* [Tracing execution flow](./tracing-execution-flow.md) - Reconstruct entry → effect by walking call edges in order.
* [Identifying implementation dependencies](./identifying-implementation-dependencies.md) - Upstream/downstream lists to bound change impact.
* [Planning code modifications](./planning-code-modifications.md) - Convert verified understanding into the smallest safe change plan.
* [Validating changes](./validating-changes.md) - Verify an edit against functions, callers, callees, tests and cross-module behaviour.
