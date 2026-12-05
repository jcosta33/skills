---
name: despaghettify
description: Analyze or refactor tangled code while preserving behavior. Use only when the user asks to untangle dense expressions, simplify branching, or separate mixed responsibilities in existing code. Exclude prose and changes to product behavior.
disable-model-invocation: true
---

# Despaghettify

1. Inspect the named code or the current diff. Identify the decision a reader struggles to follow
   or the rule a maintainer has to change in multiple places. For an analysis request, report the
   location, consequence, and smallest useful change, or explain why the code is clear. Stop before editing.
2. Before a rewrite, run the covering tests. If coverage is missing, capture representative results,
   including overlapping conditions, defaults, errors, and observable side effects where relevant.
3. Choose the simplest representation that fits the project's idioms, formatter, and lint rules:
   - If independent cases map one key to data, consider a lookup with an explicit default.
     Keep ordered guards when precedence or short-circuit evaluation explains the policy.
   - If callers repeat object construction, reuse the owning type's constructor or a named factory.
     Use a builder when staged construction prevents invalid combinations.
   - If handlers repeat a business rule or mix it with parsing, storage, or delivery, locate its
     existing owner. Separate the shared decision from I/O using the project's domain vocabulary.
     Preserve caller-specific exceptions. Report conflicting behavior before proposing a policy change.
   - A ternary nested or chained more than once becomes if/else, early returns, or a lookup table.
   - Spread used to merge more than one shallow level, or repeated in a loop, becomes explicit
     assignments or one named merge step.
   - A packed one-liner (long call chain, compound expression, several statements on one line)
     becomes one step per line with named intermediates.
   - Single-letter or abbreviated names outside tiny scopes get names from the project's vocabulary.
   - Deep nesting becomes guard clauses.
   - Control flow hidden in `&&`, `||`, or `??` side effects becomes an explicit if.
4. Preserve types, public names, and behavior. Keep edits in scope and dependency-free.
   If a wider ownership change would help, report it separately.
5. Rerun the same checks. Fix or revert any hunk that changes observed behavior.
6. Report each change by file and line, the difficulty it resolves, and why any flagged code stayed.

Done when the analysis identifies a concrete change or explains why the existing code is clear.
For a rewrite, verify that the difficulty is resolved and the before-and-after checks agree.
