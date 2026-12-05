---
type: adr
id: adr-0021
status: proposed
---

# Confirm the worker session before marking a slice assigned

In the pilot, a lead recorded an embedded investigation as a worker assignment. The user
needed a standalone session to reopen and steer. The coordinator could read the lead's
reply in its chat, but direct notification did not reach the coordinator.

This narrows ADR-0017 and ADR-0019 for persistent delivery. The role is called worker and keeps
the skill ID `delivery-worker`. The lead records how to reopen the worker session and confirms
the brief arrived there. Missing routing leaves the assignment pending. The worker retains
design and sign-off. Coders, independent reviewers and bounded helpers can still run embedded.

Adjacent owners agree on a place they can read for results and escalations. A posted reply
establishes where to check for an outcome. Direct receipt requires its own evidence.

Each role can be assigned directly. When a manager delegates to a lead, a lead to a worker, or
a worker to a scoped coder, the sender's brief tells the receiver to load and follow the named
skill before starting and to report if it is unavailable. The receiver names the loaded role and slice ID in its first reply at the agreed location. For a persistent worker assignment that reply includes the session link or reopening instructions. Lint checks the exact receiver ID and its placement while allowing the brief to be reworded. Implicit selection stays available.
The coder implements the brief. The worker personally reviews and signs the exact diff before
assigning fresh blind reviewers. These instructions apply when the task calls for a delivery handoff.
