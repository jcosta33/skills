# skills

Portable Markdown skills for coding agents. Each folder under [`skills/`](./skills/) is one
`SKILL.md` that works installed alone: no runtime, scripts, or hidden dependencies.

## Install

```bash
npx skills add jcosta33/skills -g
npx skills add jcosta33/skills --skill revolver -g
```

Re-running `add` updates present entries but never removes skills that left the catalog. Remove
those by name with `npx skills remove <names> -g`, leaving `-a` off so the shared copy and the lock
entry go too.

## Catalog

An agent can load a delivery role from its assignment, including a brief from its parent.
You can also request a role by name. The other catalog skills are explicit-only.

### Delivery roles

Start directly at the role the task needs. When delegating a delivery assignment, include the receiving role’s exact skill ID in its brief. In a persistent delivery hierarchy, the lead confirms
the slice brief reached a standalone worker session the user can reopen and steer. Name area managers
`Manager · <area>`, campaign leads `Lead · <epic or campaign>`, and workers exactly after their PR.
Leads close finished workers. Managers close finished leads. Each follow-up PR gets a fresh worker.

| Skill                                              | Use                                                 | Failure it prevents                                               |
| -------------------------------------------------- | --------------------------------------------------- | ----------------------------------------------------------------- |
| [`delivery-coder`](./skills/delivery-coder/SKILL.md) | implement a scoped brief as an embedded subagent in managed delivery | an unreviewed design change when the brief and repository differ |
| [`delivery-lead`](./skills/delivery-lead/SKILL.md) | coordinate PR workers for one epic or campaign | every diff waits for the technical lead |
| [`delivery-manager`](./skills/delivery-manager/SKILL.md) | manage priorities and budgets across campaigns in one area | separate PR sessions lose the project's dependencies |
| [`delivery-worker`](./skills/delivery-worker/SKILL.md) | own one PR, brief its coder and sign the full diff | blind review starts on an unsigned or stale head |

### Workflows

Invoke a workflow by name to apply its method to a task.

| Skill                                              | Use                                                 | Failure it prevents                                               |
| -------------------------------------------------- | --------------------------------------------------- | ----------------------------------------------------------------- |
| [`bulletproof`](./skills/bulletproof/SKILL.md)     | surface and verify the assumptions behind a claim   | an unstated assumption passed off as checked                      |
| [`debloat`](./skills/debloat/SKILL.md)             | tighten prose without losing facts                  | reformatting that keeps the bloat, or cuts that drop a fact       |
| [`despaghettify`](./skills/despaghettify/SKILL.md) | analyze or untangle dense code and repeated decisions | a readable rewrite that still scatters one rule across callers     |
| [`dissect`](./skills/dissect/SKILL.md)             | trace one code path to closure                      | "nothing calls this" from a symbol search                         |
| [`drill`](./skills/drill/SKILL.md)                 | lock name, guarantee, place, slice before coding    | new code beside an existing rule it should have reused            |
| [`panel`](./skills/panel/SKILL.md)                 | recommend one option from blind analyses            | one correlated pass dressed up as several perspectives            |
| [`revolver`](./skills/revolver/SKILL.md)           | rotate fresh reviewers one stance at a time, fixing | authors reviewing their own work; findings left unresolved        |
| [`settle`](./skills/settle/SKILL.md)               | resolve ambiguity by evidence; ask only as a choice | bare questions, guessed preferences, decisions dumped on the user |

### Micro-skills

Invoke a micro-skill by name for one recurring conversational move, such as “where are we?” or “what do you think?”

| Skill                                      | Use                                                 | Failure it prevents                                             |
| ------------------------------------------ | --------------------------------------------------- | --------------------------------------------------------------- |
| [`advisor`](./skills/advisor/SKILL.md) | get one fresh, blind second opinion | the advisor echoes the conclusion in its brief |
| [`handoff`](./skills/handoff/SKILL.md)     | paste-ready brief for a fresh agent, in chat        | a successor that redoes finished work or misses a trap          |
| [`onward`](./skills/onward/SKILL.md)       | keep going to the stop condition                    | stopping for check-ins the rules already allow                  |
| [`proper`](./skills/proper/SKILL.md)       | audit the last change for shortcuts and extra scope | stubs, masking fallbacks, and unrequested edits shipped as done |
| [`rearm`](./skills/rearm/SKILL.md)         | re-read the rules and branch state, then resume     | rules that decayed mid-session                                  |
| [`scout`](./skills/scout/SKILL.md)         | learn a target read-only, then report back          | edits made while only a report was asked for                    |
| [`sitrep`](./skills/sitrep/SKILL.md)       | status from live git, GitHub, and tests             | a status report recalled from memory                            |
| [`stepback`](./skills/stepback/SKILL.md)   | question whether the approach should exist          | polishing work that should be skipped or redone                 |
| [`tldr`](./skills/tldr/SKILL.md)           | decision-only short version                         | a summary that buries the decision under process                |
| [`wdym`](./skills/wdym/SKILL.md) | pause and explain what you meant in plain language | work continues while the user is still trying to understand the decision |
| [`wdyt`](./skills/wdyt/SKILL.md)           | judge an open proposal, the user's or yours         | agreeing with an idea because of who proposed it                |
| [`whatsnext`](./skills/whatsnext/SKILL.md) | one recommended next step and why                   | a menu of options with no pick                                  |

None of these writes a document of its own; each answers in chat or edits its target. Skills that
write Corpus artifacts ship with [Corpus](https://github.com/jcosta33/corpus). Sources behind the
skills: [`docs/sources.md`](./docs/sources.md). Decisions: [`docs/adrs`](./docs/adrs/README.md).

## Security

Inspect instructions before installation: you are installing words into an agent's head. Payloads
are Markdown, plus a two-line invocation policy in each skill.
