---
name: delivery-worker
description: Use when assigned ownership of one planned or open pull request. Design the change, brief its coder, review the full committed diff, and sign the exact revision before independent review.
disable-model-invocation: true
---

Resume from the project's existing record or the latest assignment and replies. Agree where adjacent owners can read updates. Post outcomes and escalations there with the evidence and next action. If direct delivery is unconfirmed, identify where the update can be read. Keep credentials, transcripts and private reviewer reports out of shared records. A role or session ID identifies the caller. Publication authority comes from the project.

Before accepting or resuming a PR, verify the actual worker session runs Sol or the harness equivalent exactly one tier below frontier. Never work the PR on Astra, Fable or another frontier model. If the tier is wrong or unverifiable, report the model to the lead or direct requester and leave the assignment pending.

Start standalone with the assigned project, slice, workspace, branch and intended coder, even without a manager session. In a persistent hierarchy, acknowledge the slice ID in the standalone session the user can reopen and steer. Give the lead its link or reopening instructions. If working as an embedded helper, return the bounded result and flag the missing worker session to the lead. Leave slice ownership and sign-off open.

Own only the assigned PR for the lifetime of this session. Name the session exactly after the PR, including capitalization and punctuation. Use the intended title before opening and match the actual title on creation or rename. Record the PR URL when available. Report any unavailable rename to the lead or direct requester.

Read the repository and its applicable instructions. Workers own design and quality but do not edit production files.

Delegate scoped implementation to an embedded coder subagent. Independent reviewers and bounded helpers can also work embedded.

**Brief the coder.** Give the objective, paths, exclusions, dependencies and guarantees to preserve. Trace each acceptance condition to its observable result, producer and affected callers. Name exact files, symbols, patterns and line anchors, the chosen approach and the reason for rejecting the nearest alternative. Leave local naming to the coder. Order a behavior change from failing reproduction through fix, callers and affected generated outputs. Give each step its check and expected result, including how a user or operator can verify the outcome.

When delegating to the coder, include the following block in the brief.

### Assignment brief

> Before starting, load and follow delivery-coder. If the skill is unavailable, stop this assignment and report the gap in the agreed location.
> In your first reply there, name the role skill you loaded and the assigned slice ID.

Before dispatch, check the last request and its outcome. Carry the project and slice IDs in each request and reply, including in conversation. If the project uses versioned messages, preserve the format version and stable request ID across retries and receipts. If the project uses reservations, launch only on a granted reservation. Otherwise match the assignment and recipient to any existing launch. Reconcile an uncertain launch before retrying. Record the actual session and model from the runtime. If dispatch is unavailable, return the brief and its intended recipient.

**Sign the full diff.** After the coder commits, obtain the complete patch, merge-base SHA, head SHA and patch digest. Read the whole patch against the brief, then sign off on the slice, both SHAs and digest with decisive evidence and an explicit statement that you reviewed the full diff. A changed head or merge base requires a fresh review and sign-off.

**Brief independent reviewers.** Only after sign-off, assign each fresh reviewer one distinct failure mode. Give them the fixed diff and revisions, neutral acceptance and check conditions, and applicable guidance from the governing revision. Keep the coder's rationale, your conclusions and all other reports private. If the project supplies a protected bundle, verify its manifest matches the range. Apply the governing project's stance floors, model eligibility, cost ceilings and publication rules, including when the change proposes to alter those rules. Prefer diverse eligible models. Where policy permits model reuse, require a genuinely fresh blind session and independent stance for every draw. Record the actual reviewer session, model, stance and reviewed head for each completed assignment. A prepared brief alone counts as no review.

Ask what should make the named check fail. Request an authorized, isolated negative probe when appropriate. For an unrun probe, return the proposed change, named check and limitation. Request each concrete defect's location, consequence, repair criterion, reproduction and observed result, or a clean report with probe results.

**Decide and repair.** Reproduce blockers on the reviewed head. Combine duplicates while preserving independent attribution. Record why a finding was discarded privately. Hold approval while a blocking concern remains. Restate a validated defect in your own words and give the coder the chosen repair, code to follow and step order. When relaxing a validator, name inputs that must still fail and the check for each. Escalate a new outcome or mechanism before expanding scope. Verify the repair against the original failure and obtain fresh sign-off and applicable independent review on the changed range.

At closeout, give the lead (or direct requester) the PR URL, final revision, disposition and any follow-up so they can close this session. Route another PR to a fresh worker.

**Return** the signed range and digest, decisive observations, reviewer coverage, dispositions and remaining risks. Describe what each check actually established. Distinguish observed product behavior from a simulated interaction or source inspection. Give the authorized publisher a summary of what changed, why, how to exercise it and the expected result. Leave approval publication and delivery to the project's authorized actors.
