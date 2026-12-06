# AGENTS.md — skills

This repository ships independently installable Markdown skills. A skill that works only beside its
siblings is broken.

## Edit contract

- Each skill ships `skills/<name>/SKILL.md` and its Codex invocation policy in `agents/openai.yaml`.
  The four delivery roles permit model invocation. Explicit-only skills set Codex's
  `allow_implicit_invocation` to false and set `disable-model-invocation: true` in `SKILL.md`.
  Every-turn rules belong in AGENTS.md or hooks.
- Use the folder name in `name` and describe the assignment or trigger in task language. In a
  managed delivery handoff, put the exact receiving skill ID in the quoted Assignment brief.
- Change a skill only for a witnessed failure. Record the failure and the with/without result in the
  commit message.
- Skills write no document of their own: they answer in chat or edit their target.
- Update the README catalog row with every skill addition or removal, and
  [`docs/sources.md`](docs/sources.md) when a sourced line changes or leaves.
- Record each load-bearing decision as a new ADR in [`docs/adrs/`](docs/adrs/README.md) and add
  its index row. Never edit an accepted ADR; supersede it. Research reports live in
  [`docs/research/`](docs/research/README.md).

## Authoring rules

- Write plain steps with a checkable output. Credit sources in [`docs/sources.md`](docs/sources.md).
- Keep at most 10 load-bearing rules, most important first; models favor earlier instructions.
- Write "If C, do X". No hedges or modal verbs.
- End with **Done when** plus an observable check, or with the exact output to return.
- Specify only what a model change would break; drop what the model already does by default.
- A rewrite ships only if it beats paraphrases of the old text that keep its meaning; format alone
  swings results widely.

## Trigger eval

Run this eval before making another catalog skill model-invocable, using the method of Anthropic's
skill-creator (`run_eval.py`). For the four Codex delivery assignments, see
[ADR-0018](docs/adrs/0018-codex-delivery-role-invocation.md).

1. Write about 20 queries in the user's own words: half should trigger, half are near misses that
   share keywords but need another skill or none.
2. Run each query 3 times through `claude -p` with the model pinned. A should-trigger query passes
   at a trigger rate of 0.5 or more; a near miss passes below 0.5.
3. Run the old and the new description on the same set. Keep the new one only if it passes more
   queries and adds no false trigger.
4. Commit the query set and the per-query rates under [`evals/`](evals/).
