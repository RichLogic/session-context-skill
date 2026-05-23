#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-$(pwd)}"

if [[ ! -d "$TARGET" ]]; then
  echo "Target workspace does not exist: $TARGET" >&2
  exit 1
fi

copy_if_missing() {
  local src="$1"
  local dst="$2"
  if [[ -e "$dst" ]]; then
    echo "exists: $dst"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
  echo "created: $dst"
}

append_once() {
  local file="$1"
  local snippet="$2"
  local marker="$3"
  if [[ -e "$file" ]]; then
    if grep -Fq "$marker" "$file"; then
      echo "already configured: $file"
      return
    fi
    {
      printf '\n'
      cat "$snippet"
      printf '\n'
    } >> "$file"
    echo "appended: $file"
    return
  fi
  cp "$snippet" "$file"
  echo "created: $file"
}

copy_if_missing "$ROOT/templates/ai/README.md" "$TARGET/.ai/README.md"
copy_if_missing "$ROOT/templates/ai/MEMORY.md" "$TARGET/.ai/MEMORY.md"
copy_if_missing "$ROOT/templates/ai/STATE.md" "$TARGET/.ai/STATE.md"
copy_if_missing "$ROOT/templates/ai/HANDOFF.md" "$TARGET/.ai/HANDOFF.md"
copy_if_missing "$ROOT/templates/ai/SESSION_LOG.md" "$TARGET/.ai/SESSION_LOG.md"

copy_if_missing "$ROOT/.agents/skills/session-context/SKILL.md" "$TARGET/.agents/skills/session-context/SKILL.md"
copy_if_missing "$ROOT/.claude/skills/session-context/SKILL.md" "$TARGET/.claude/skills/session-context/SKILL.md"

append_once "$TARGET/AGENTS.override.md" "$ROOT/templates/AGENTS.override.md" "session-context"
append_once "$TARGET/CLAUDE.local.md" "$ROOT/templates/CLAUDE.local.md" "session-context"

if [[ -d "$TARGET/.git" ]]; then
  exclude="$TARGET/.git/info/exclude"
  touch "$exclude"
  for pattern in \
    ".ai/" \
    ".agents/skills/session-context/" \
    ".claude/skills/session-context/" \
    "AGENTS.override.md" \
    "CLAUDE.local.md"
  do
    if ! grep -Fxq "$pattern" "$exclude"; then
      printf '%s\n' "$pattern" >> "$exclude"
      echo "excluded: $pattern"
    fi
  done
fi

echo "session-context installed in $TARGET"
