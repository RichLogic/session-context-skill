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

## Native Install

You do not need to download this repository manually. Add this GitHub repository
as a plugin marketplace, then install the `session-context` plugin from it.

### Codex

```bash
codex plugin marketplace add RichLogic/session-context-skill
codex plugin add session-context@session-context-skill
```

### Claude Code

```bash
claude plugin marketplace add RichLogic/session-context-skill
claude plugin install --scope user session-context@session-context-skill
```

Use `--scope project` or `--scope local` instead of `--scope user` if you want
the Claude Code plugin installed only for a project or local checkout.

After native plugin installation, use `/session-context init mode` inside a
target workspace to create the local private context files.

## What Init Mode Creates

Inside a target workspace:

```text
.ai/
  README.md
  MEMORY.md
  STATE.md
  HANDOFF.md
  SESSION_LOG.md

AGENTS.override.md
CLAUDE.local.md
```

If the target workspace is a Git repository, init mode appends local-only ignore
rules to `.git/info/exclude`, not `.gitignore`.

Native plugin installation already provides the skill, so init mode does not
copy `.agents/skills/session-context/` or `.claude/skills/session-context/` into
the workspace unless you explicitly ask for project-local skill copies.

## Optional Workspace Installer

The repository also includes a shell installer for manual local setup. Native
plugin installation is preferred for normal use.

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

## Use With Slash

In Codex, open the slash palette with `/` and select the `session-context`
skill. After selecting it, provide the mode you want:

```text
/session-context init mode
```

```text
/session-context new session read mode
```

```text
/session-context summary/update mode
```

```text
/session-context repair mode
```

Claude Code also resolves skills by slash name, so the same pattern works
there when the project skill is installed:

```text
/session-context init mode
```

## Use With Plain Text

If slash completion is unavailable or the current session has not refreshed its
skill index yet, use plain text:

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

After installing into an already-open Codex or Claude Code session, start a new
session or refresh the tool's skill list if `/session-context` does not appear
immediately.

## Safety

Never store secrets, tokens, credentials, private keys, cookies, or sensitive
user data in `.ai/`.
