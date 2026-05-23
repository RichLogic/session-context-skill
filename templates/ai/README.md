# Local AI Context
This directory stores local private context for AI coding agents.
It is intentionally not committed to Git.
## Files
- `MEMORY.md` — long-term project memory.
- `STATE.md` — current working state.
- `HANDOFF.md` — short handoff for the next session.
- `SESSION_LOG.md` — append-only session history.
## Scope
This system only manages memory, state, and session handoff.
It does not manage:
- ADRs
- Requirements
- Traceability
- Test coverage
- CI
- Pull requests
- Issue workflows
- Code review policy
## Safety
Do not store secrets, tokens, credentials, private keys, cookies, or sensitive user data here.
