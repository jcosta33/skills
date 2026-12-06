---
type: adr
id: adr-0024
status: accepted
---

# Permit receiving agents to invoke delivery roles

ADR-0018 enabled assignment-based selection in Codex. ADR-0021 requires a receiver to load
its named role before starting. The blanket manual-only frontmatter rule still blocked the
Claude Code Skill tool from doing so, even when the parent named the role in its brief.

Omit the manual-only flag on all four delivery roles. Keep their Codex implicit-invocation
policy enabled. Other catalog entries remain explicit-only. A managed brief still names the
exact role, and the receiver reports an unavailable skill before starting its assignment.
