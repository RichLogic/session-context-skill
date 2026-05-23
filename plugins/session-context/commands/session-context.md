---
description: Manage local AI memory, state, session logs, and handoff.
---

Use the `session-context` skill.

Interpret the arguments as the requested mode:

- `init`: initialize local private context files in the current workspace.
- `read` or `new session`: read handoff, state, memory, latest log entries, and git status.
- `update`, `summary`, or `handoff`: update state, handoff, session log, and stable memory when appropriate.
- `repair`: repair missing, malformed, contradictory, or bloated context files.

Arguments: $ARGUMENTS

Keep the skill scope limited to local AI memory, state, session handoff, and session logs. Do not modify business code, ADRs, requirements, traceability, tests, CI, code review policy, or PR/issue workflows.
