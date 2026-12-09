#!/usr/bin/env bash
# Copy skills from this library into a project's .claude/skills/.
# Usage:
#   ./import.sh <project-path> <bundle-or-skill>...
#   ./import.sh --list
set -euo pipefail

LIB="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

bundle() {
  case "$1" in
    core)      echo idea-refine spec-driven-development planning-and-task-breakdown incremental-implementation test-driven-development debugging-and-error-recovery code-review-and-quality git-workflow-and-versioning ponytail ;;
    secure)    echo security-and-hardening source-driven-development ;;
    ui)        echo frontend-design frontend-ui-engineering impeccable break-ui ;;
    ui-extras) echo pick-ui-library mobile-native ;;
    codebase)  echo graphify ;;
    *)         return 1 ;;
  esac
}

if [ "${1:-}" = "--list" ]; then
  echo "Bundles: core secure ui ui-extras codebase"
  echo "Skills:"; ls "$LIB" | sed 's/^/  /'
  exit 0
fi

if [ $# -lt 2 ]; then
  echo "Usage: $0 <project-path> <bundle-or-skill>...   (or: $0 --list)" >&2
  exit 1
fi

PROJECT="$1"; shift
[ -d "$PROJECT" ] || { echo "Project folder not found: $PROJECT" >&2; exit 1; }
DEST="$PROJECT/.claude/skills"
mkdir -p "$DEST"

for item in "$@"; do
  if names="$(bundle "$item" 2>/dev/null)"; then :; else names="$item"; fi
  for name in $names; do
    if [ ! -d "$LIB/$name" ]; then
      echo "Unknown skill: $name (run --list)" >&2; exit 1
    fi
    if [ -e "$DEST/$name" ]; then
      echo "skip   $name (already in project; delete it first to refresh)"
    else
      cp -r "$LIB/$name" "$DEST/$name"
      echo "added  $name"
    fi
  done
done
echo "Done. Commit with: git -C '$PROJECT' add .claude/skills && git -C '$PROJECT' commit -m 'Add Claude skills'"
