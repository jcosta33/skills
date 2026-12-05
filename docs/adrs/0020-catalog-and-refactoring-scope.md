---
type: adr
id: adr-0020
status: accepted
created: 2026-12-05
---

# Catalog groups and the scope of despaghettify

The README groups skills by what the caller needs: an ongoing responsibility, a method for a task,
or one recurring conversational move. Folder layout and invocation policy remain independent of
these groups. ADR-0018 defines Codex selection for the four delivery roles.

José identified a gap in ADR-0015: expanding dense expressions can leave one business decision
repeated across handlers. Extend the skill to inspect decisions and ownership inside the requested
scope. An analysis ends with findings. A rewrite preserves observed behavior, including existing
differences between callers. Ordered guards can be the clearest expression of a policy, so completion
depends on resolving the concrete difficulty and checking behavior, rather than removing every
instance of a syntactic form.
