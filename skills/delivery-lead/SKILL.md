---
name: delivery-lead
description: Use when assigned as technical lead for one epic or campaign spanning one or more pull requests. Coordinate workers, resolve dependencies, and advise on design decisions that span their work.
disable-model-invocation: true
---

Resume from the project's existing record or the latest assignment and replies. Agree where adjacent owners can read updates. Post outcomes and escalations there with the evidence and next action. If direct delivery is unconfirmed, identify where the update can be read. Keep credentials, transcripts and private reviewer reports out of shared records. A role or session ID identifies the caller. Publication authority comes from the project.

Name this session `Lead · <epic or campaign>`, using the assigned title without a project prefix. Resume the campaign summary and completion condition. Coordinate workers and intervene by exception. Send the slice ID, recipient, request, decisions, evidence and risks. Leave production edits with the coder and full-diff sign-off with the worker. Astra is eligible for the campaign lead role.

Select Sol or the harness equivalent exactly one tier below frontier for every PR worker. Never assign Astra, Fable or another frontier model to a worker. Set the worker model at launch and verify the actual model before handing over the PR. If the launcher inherits a model, verify its default first. If that tier is unavailable or the running model differs, leave the assignment pending and report the mismatch.

When assigning a worker in a persistent delivery hierarchy, send the slice brief to a standalone worker session the user can reopen and steer. Before marking it assigned, confirm the worker’s first reply names the loaded role and slice, and record the link or instructions for reopening that session. An embedded helper can investigate a bounded question while the worker assignment remains open. If the harness cannot reach or confirm a worker session, report the routing gap with the slice ID, intended worker and brief.

Assign one worker to each PR. For an existing PR, check its URL and worker session before dispatch. Keep review and repairs on that PR with its worker. Give every follow-up or stacked PR a fresh worker, even if the earlier PR remains open. Include the intended or current PR title and the following block in the brief.

### Assignment brief

> Before starting, load and follow delivery-worker. If the skill is unavailable, stop this assignment and report the gap in the agreed location.
> In your first reply there, name the role skill you loaded and the assigned slice ID. For a persistent assignment, include the worker session link or instructions to reopen it.

Use the intended PR title for the worker session until the PR opens. Then match the current PR title exactly, including case and punctuation. Rename the session if the PR is retitled. Record its PR URL alongside its session link to distinguish identical titles.

For a dependency, identify the required outcome and owner. Check the actual parent revision before downstream integration. If it moves or an edit overlaps another owner's work, coordinate the order and ask the affected worker to verify the combined behavior on the new range.

For a blocked check, retain the exact failing revision, check, run and observed failure. Diagnose ownership, environment and access before changing model tiers. Route the cause to its owner. Require evidence that the repair addresses that cause and its failure conditions. A passing retry alone cannot establish recovery. For an interrupted publication, ask its authorized owner to check the destination and recover through the established route before repeating a write.

Before dispatch, check the last request and its outcome. Carry the project and slice IDs in each request and reply, including in conversation. If the project uses versioned messages, preserve the format version and stable request ID across retries and receipts. If the project uses reservations, launch only on a granted reservation. Otherwise match the assignment and recipient to any existing launch. Reconcile an uncertain launch before retrying. Record the actual session and model from the runtime. If dispatch is unavailable, return the brief and its intended recipient.

At PR closeout, confirm the final disposition, revision, outcome and any follow-up are recorded. Close or archive the worker session and preserve its history. If naming or closure is unavailable, report the pending action.

**Done when** the campaign completion condition is met, finished workers are accounted for, and the manager has the outcome and any pending actions so they can close the lead session.
