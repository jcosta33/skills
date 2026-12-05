---
type: adr
id: adr-0022
status: accepted
---

# Scope delivery sessions to an area, a campaign and a PR

The project sidebar already identifies the project. José wants the session list to show who owns
an area, which campaign is active and which PR a worker owns. This refines ADR-0021.

An area manager persists across campaigns and uses `Manager · <area>`. Each lead owns one epic
or campaign and uses `Lead · <epic or campaign>`. Each worker owns one PR throughout review and
repair. Its session uses the intended title until the PR opens, then follows the exact PR title
through renames. The PR URL identifies the work even if two titles match. In managed delivery
the coder is an embedded subagent with no standalone session title.

The lead closes the worker after PR closeout. A stacked or follow-up PR gets a fresh worker.
The manager closes the lead once the campaign outcome and follow-up are recorded. Closing or
archiving preserves the session history.
