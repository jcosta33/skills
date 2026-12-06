# Architecture decision records

One record per load-bearing decision about this catalog: its context, the decision, the rationale,
and the evidence. Form follows the short ADRs of [Corpus](https://github.com/jcosta33/corpus/tree/main/docs/adrs).

An accepted ADR is not edited in place. A changed decision gets a new ADR that names the one it
supersedes or narrows, and this index records the new disposition.

| ADR | Decision | Status |
| --- | --- | --- |
| [ADR-0001](./0001-seven-skill-catalog-and-settle-rename.md) | Cut the catalog to seven skills; ask-user becomes settle | Accepted |
| [ADR-0002](./0002-delete-promote-remember-triple-check.md) | Delete promote, remember and triple-check | Accepted |
| [ADR-0003](./0003-dissect-distinct-from-bulletproof.md) | dissect stays distinct from bulletproof | Accepted |
| [ADR-0004](./0004-revolver-frozen.md) | revolver is conceptually frozen | Accepted |
| [ADR-0005](./0005-no-versioning-single-consumer.md) | No versioning; one consumer | Accepted |
| [ADR-0006](./0006-user-invoked-micro-skills.md) | Micro skills are user-invoked and ship agents/openai.yaml | Accepted |
| [ADR-0007](./0007-no-thinker-or-method-names.md) | Skills carry the plain procedure, never its name | Accepted |
| [ADR-0008](./0008-descriptions-in-the-users-words.md) | Method-skill descriptions use the user's words, gated by a trigger eval | Accepted; narrowed by ADR-0014 |
| [ADR-0009](./0009-debloat-keeps-counter-default-rules.md) | debloat cuts default-following rules and keeps counter-default ones | Accepted |
| [ADR-0010](./0010-skills-measured-as-second-passes.md) | Skills are measured as on-demand second passes | Accepted |
| [ADR-0011](./0011-panel-and-bulletproof-fix-texts.md) | Ship the panel and bulletproof second-pass fix texts | Accepted |
| [ADR-0012](./0012-wdyt-judges-the-users-idea.md) | wdyt judges an idea the user proposes | Superseded by ADR-0016 |
| [ADR-0013](./0013-micro-skill-revisions-from-research.md) | Revise the micro skills from the research | Accepted |
| [ADR-0014](./0014-every-skill-manual-only.md) | Every skill is manual-only | Accepted, narrowed by ADR-0018 |
| [ADR-0015](./0015-despaghettify.md) | Add despaghettify for dense code | Accepted, extended by ADR-0020 |
| [ADR-0016](./0016-wdyt-judges-any-open-proposal.md) | wdyt judges an open proposal, the user's or the agent's | Accepted |
| [ADR-0017](./0017-portable-delivery-roles.md) | Package four delivery roles for independent manual use | Accepted, narrowed by ADR-0018 |
| [ADR-0018](./0018-codex-delivery-role-invocation.md) | Codex can select four delivery roles by assignment | Accepted, extended by ADR-0024 |
| [ADR-0019](./0019-delivery-briefs-and-evidence.md) | Keep generic briefs and evidence with their delivery role | Accepted |
| [ADR-0020](./0020-catalog-and-refactoring-scope.md) | Group skills by use and extend scoped refactoring to decisions and ownership | Accepted |
| [ADR-0021](./0021-worker-session-handoff.md) | Confirm a reopenable worker session for persistent delivery | Accepted |
| [ADR-0022](./0022-delivery-session-scopes.md) | Scope and name delivery sessions and assign parent closeout | Accepted |
| [ADR-0023](./0023-pr-worker-model-tier.md) | Assign PR workers to the tier immediately below frontier | Accepted |
| [ADR-0024](./0024-delivery-role-model-invocation.md) | Allow receiving agents to invoke the four delivery roles | Accepted |
