# Local Claude Code Context Instructions
This file is local and private. It must not be committed.
Use the `session-context` skill for local AI memory, state, and session handoff.
## Local context files
Read when relevant:
1. `.ai/HANDOFF.md`
2. `.ai/STATE.md`
3. `.ai/MEMORY.md`
4. `.ai/SESSION_LOG.md`
## Scope
This local context system only manages memory, state, and handoff.
It does not manage:
- ADRs
- Requirements
- Traceability
- Tests
- Code review
- CI
- PRs
- Issues
## Rules
- Do not store secrets in `.ai/`.
- Do not treat `.ai/STATE.md` as more authoritative than current user instructions or current repository state.
- At the start of a new session, use `session-context` in new session read mode.
- At the end of a session, use `session-context` in summary/update mode.
