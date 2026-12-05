---
type: adr
id: adr-0019
status: accepted
created: 2026-12-05
---

# ADR-0019 - Keep reusable delivery briefs with their owners

The catalog roles assumed a delivery record with ticket reservations. Detailed guidance on how to
brief an author, verify a repair and question a blind reviewer still lived in one project's
runbook. That left an installed worker with named responsibilities and too little instruction
for carrying them out.

Use the project's existing records or the current assignment and replies. A session counts only
when the runtime confirms it. The senior worker briefs the coder, signs the full diff, briefs
fresh reviewers and adjudicates findings. The coder reproduces and checks the scoped change.
The lead handles dependencies and blocked checks. The manager retains priorities, budgets and the
project-wide outcome.

This clarifies [ADR-0017](./0017-portable-delivery-roles.md). Each repository keeps its own
publication commands, credential handling, CI gates, review thresholds and recovery procedures.
Invocation continues to follow [ADR-0018](./0018-codex-delivery-role-invocation.md).
