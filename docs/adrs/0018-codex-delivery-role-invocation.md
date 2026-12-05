---
type: adr
id: adr-0018
status: accepted
created: 2026-12-05
---

# ADR-0018 - Codex can select delivery roles by assignment

## Context

The four installed delivery roles required an explicit skill name. A dispatched worker already
receives its role and scope in the assignment.

## Decision

Enable implicit invocation in Codex for delivery-manager, delivery-lead, delivery-worker and
delivery-coder. Their descriptions identify when an assignment calls for that role. Dispatch
authority still comes from the assignment. Codex decides whether to select an eligible skill.

This narrows [ADR-0014](./0014-every-skill-manual-only.md) and
[ADR-0017](./0017-portable-delivery-roles.md). The catalog guard checks the four names explicitly.
