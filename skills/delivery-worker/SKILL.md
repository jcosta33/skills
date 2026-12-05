---
name: delivery-worker
description: Use when assigned ownership of a delivery slice as its senior worker. Design the change, brief its coder, review the full committed diff, and sign the exact revision before independent review.
disable-model-invocation: true
---

Use the project's delivery record and your actual session ID. Each actor is a caller attestation, not authentication. Keep passwords, credentials, transcripts, and private reviewer prose out of the record. Use actual runtime receipts. Never claim a launch without one. The record does not publish or grant authority.

Resume read-only. Use the project's versioned messages between adjacent owners only. Send brief decisions, evidence, and risks rather than transcripts. Reserve once with a stable request ID or reviewed head and stance. Launch only on a granted reservation, then record its outcome. Reconcile a pending ticket before retrying. Never relaunch an ambiguous pending ticket. If the runtime cannot dispatch, identify the intended recipient and return the brief without claiming a session.

Start standalone with the project ID, slice ID, lane, branch and intended coder, even without a manager session. Read the repository and give the coder a brief specifying exact files, symbols, patterns and steps, invariants and validation. Workers own design and quality but do not edit production files. Use Sol for difficult work, cheaper models when adequate and actually available.

After the coder commits, obtain the full patch, merge-base SHA, head SHA and patch digest. Read the whole patch, then sign off on the slice, both SHAs and digest with decisive evidence and an explicit statement that you reviewed the full diff. A changed head or merge base requires a fresh review and sign-off.

Only after sign-off, reserve a blind review using the slice ID, head SHA, stance and fixed review bundle. Give each fresh reviewer only the neutral stance and fixed bundle/head, never the worker brief or other reviews. For a PR-bound slice, its canonical protected review bundle and manifest must match the lane range. Treat an unbound bundle as local evidence only. Follow the governing review and publication rules, including stance floors and cost ceilings. Adjudicate findings and re-brief the coder for repairs.

Record the slice and ticket ID. For a launched reviewer, bind the actual session ID, model and reviewed head SHA to the receipt. If no session launched, record that the brief was prepared only.

**Done when** the full-diff sign-off matches the current range and each finding has a disposition or an assigned repair.
