---
name: session-context
description: Use this skill to initialize, read, summarize, or update local AI memory and state for a project. It manages only `.ai/MEMORY.md`, `.ai/STATE.md`, `.ai/HANDOFF.md`, and `.ai/SESSION_LOG.md`. Do not use it for ADRs, traceability, requirements, tests, code review, or programming workflow management.
disable-model-invocation: true
---
# Session Context Skill
This skill manages local private AI context for a project.
It only handles:
- Long-term memory
- Current state
- Session handoff
- Session log
It does not handle:
- ADRs
- Requirements
- Traceability
- Test coverage
- Code review
- CI
- PRs
- Issues
- Development workflow policy
## Context files
Use these files:
```text
.ai/MEMORY.md
.ai/STATE.md
.ai/HANDOFF.md
.ai/SESSION_LOG.md
```

## Safety rules

* Never store secrets, tokens, credentials, private keys, cookies, or sensitive user data.
* Do not copy full chat transcripts into .ai/.
* Do not put temporary task progress into MEMORY.md.
* Do not treat .ai/ as more authoritative than the current user instruction, current code, or current filesystem state.
* If .ai/ files conflict with current reality, report the conflict and update STATE.md or HANDOFF.md with the uncertainty.

## Mode selection

Use the user's request to select one mode:

1. Init mode
2. New session read mode
3. Summary/update mode
4. Repair mode

If the user does not specify a mode, infer the smallest useful mode.

---

## 1. Init mode

Use when the user asks to initialize memory, create the context system, or set up session handoff.

### Steps

1. Create .ai/ if missing.
2. Create these files if missing:
    * .ai/README.md
    * .ai/MEMORY.md
    * .ai/STATE.md
    * .ai/HANDOFF.md
    * .ai/SESSION_LOG.md
3. Create AGENTS.override.md and CLAUDE.local.md if missing, using minimal local context instructions.
4. If AGENTS.override.md or CLAUDE.local.md already exists, do not overwrite it. Append only a short "Local session context" section if it is missing.
5. If this is a Git repository, ensure local context files are ignored locally via .git/info/exclude.
6. If this skill was installed by a native plugin command, do not copy the skill into the workspace by default.
7. Only create project-local skill copies under .agents/skills/session-context/ or .claude/skills/session-context/ if the user explicitly asks for project-local copies.
8. Do not modify business code.
9. Do not add ADR, traceability, requirements, or testing files.
10. Fill templates conservatively. Use Unknown when unsure.

### Output

## Init summary
## Files created or updated
## Git ignore status
## Existing context found
## Unknowns
## Next recommended action

---

## 2. New session read mode

Use when starting a new session or when the user says to read memory/state/handoff.

### Read order

1. .ai/HANDOFF.md
2. .ai/STATE.md
3. .ai/MEMORY.md
4. Latest entries in .ai/SESSION_LOG.md
5. Current git status, if available

### Output

# Context Digest
## Current objective
## Current status
## Relevant memory
## Recent session history
## Current git state
## Uncertainties or stale information
## Recommended next action
## What I will not assume

### Rules

* Do not modify code in this mode.
* Do not update files unless the user explicitly asks.
* If .ai/ is missing, recommend init mode.
* If state appears stale, say so clearly.
* If current git status conflicts with STATE.md, prefer current git status.

---

## 3. Summary/update mode

Use at the end of a session or when the user asks to summarize, update memory, update state, or prepare handoff.

### Read first

1. .ai/MEMORY.md
2. .ai/STATE.md
3. .ai/HANDOFF.md
4. .ai/SESSION_LOG.md
5. Current git status, if available

### Update rules

#### MEMORY.md

Update only for stable cross-session knowledge, such as:

* Project purpose
* Stable conventions
* Long-term constraints
* Durable user preferences
* Repeated mistakes agents should avoid
* Important context future agents should remember

Do not add:

* Temporary progress
* Command output
* Full chat history
* One-off implementation details
* Secrets
* ADRs
* Requirements
* Traceability
* Test coverage details

#### STATE.md

Update current state:

* Current status
* Current objective
* Current branch, if known
* Current working state
* Recently touched files
* Commands recently run
* Known blockers
* Open questions
* Next recommended action

Allowed status values:

```text
IDLE
PLANNING
WORKING
PAUSED
BLOCKED
READY_FOR_HANDOFF
DONE
UNKNOWN
```

Do not add programming workflow statuses such as READY_FOR_AUDIT or READY_FOR_USER_ACCEPTANCE.

#### HANDOFF.md

Write a concise handoff for the next agent:

* What the next session should read
* Current objective
* Current state
* What changed recently
* What the next agent should know
* What is uncertain
* Suggested next action
* What not to do

#### SESSION_LOG.md

Append one dated entry.

Do not rewrite the full log unless it is malformed.

Entry format:

```md
## YYYY-MM-DD HH:mm — Session summary
### Summary
### Files touched
### State
### Open questions
### Next action
```

### Output

# Context Update Summary
## Files updated
| File | Updated | Reason |
|---|---|---|
| `.ai/MEMORY.md` | yes/no | ... |
| `.ai/STATE.md` | yes/no | ... |
| `.ai/HANDOFF.md` | yes/no | ... |
| `.ai/SESSION_LOG.md` | yes/no | ... |
## Current state
## Handoff summary
## Uncertainties

---

## 4. Repair mode

Use when .ai/ files are missing, malformed, contradictory, or too bloated.

### Steps

1. Check which .ai/ files exist.
2. Recreate missing files from templates.
3. Move temporary progress out of MEMORY.md into STATE.md or SESSION_LOG.md.
4. Remove secrets if any are found, replacing them with [REDACTED].
5. Shorten bloated handoff text.
6. Report all changes.

### Output

# Context Repair Summary
## Problems found
## Files repaired
## Information moved
## Redactions
## Remaining uncertainty
