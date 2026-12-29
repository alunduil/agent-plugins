#!/usr/bin/env bash
# PostToolUse hook: run prek on the just-edited file, so a lint failure
# surfaces at the edit that caused it.
#
# Exit 0 = pass, or nothing to lint; exit 2 shows stderr to Claude on
# its next turn. Unparseable input exits 0, so a broken payload skips
# linting without blocking every edit.

set -euo pipefail

input="$(cat)"

file_path="$(jq -r '.tool_input.file_path // .tool_input.notebook_path // empty' \
  <<<"$input" 2>/dev/null || true)"
[ -n "$file_path" ] || exit 0
[ -e "$file_path" ] || exit 0

command -v prek >/dev/null || exit 0

repo_root="$(git -C "$(dirname "$file_path")" rev-parse --show-toplevel 2>/dev/null || true)"
[ -n "$repo_root" ] || exit 0
[ -f "$repo_root/.pre-commit-config.yaml" ] || exit 0

if ! output="$(cd "$repo_root" && prek run --files "$file_path" 2>&1)"; then
  cat >&2 <<EOF
prek reported issues on $file_path. Some hooks may have fixed the
file; re-read it before continuing:

$output
EOF
  exit 2
fi
exit 0
