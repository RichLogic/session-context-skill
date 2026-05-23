# session-context

Local private AI context skill for Codex and Claude Code.

This project packages a reusable `session-context` skill that helps AI coding
agents maintain project-local context without committing that context to Git.

It manages only:

- long-term memory;
- current state;
- session handoff;
- session log.

It does not manage:

- ADRs;
- requirements;
- traceability;
- test coverage;
- code review;
- CI;
- pull requests;
- issues;
- development workflow policy.

## What Gets Installed

Into a target workspace:

```text
.ai/
  README.md
  MEMORY.md
  STATE.md
  HANDOFF.md
  SESSION_LOG.md

.agents/
  skills/
    session-context/
      SKILL.md

.claude/
  skills/
    session-context/
      SKILL.md

AGENTS.override.md
CLAUDE.local.md
```

If the target workspace is a Git repository, the installer appends local-only
ignore rules to `.git/info/exclude`, not `.gitignore`.

## Install Into A Workspace

From this repository:

```bash
./scripts/install.sh /path/to/workspace
```

If no path is passed, the installer uses the current directory:

```bash
./scripts/install.sh
```

The installer does not overwrite existing context files. If a local instruction
file already exists, it appends a short `Local session context` section only if
that section is not already present.

## Use

In Codex or Claude Code:

```text
Use session-context init mode.
```

```text
Use session-context new session read mode.
```

```text
Use session-context summary/update mode.
```

```text
Use session-context repair mode.
```

## Safety

Never store secrets, tokens, credentials, private keys, cookies, or sensitive
user data in `.ai/`.
