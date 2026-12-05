---
type: adr
id: adr-0017
status: accepted
created: 2026-12-05
---

# ADR-0017 - Four independently installable delivery roles

## Context

The four pilot role files named one project's package scripts and an absolute SSD path.
Their design, dispatch and review instructions applied beyond that checkout, but invoking the
named scripts required that project's tooling.

## Decision

Keep the manager, technical lead, senior worker and coder as separate manual skills under
[ADR-0014](./0014-every-skill-manual-only.md). Each can be installed alone. The senior worker owns
the full-diff sign-off before independent blind review. Each project supplies its own records,
launchers, credentials, review policy and publication gates.

## Evidence

The source files coupled all four roles to local commands. The catalog entries now describe the
same responsibilities in terms of each project's own interfaces. Verification for this move covers
the catalog's required PR checks and inspection of the four installed files. Behavioral trials are
outside the requested scope.
