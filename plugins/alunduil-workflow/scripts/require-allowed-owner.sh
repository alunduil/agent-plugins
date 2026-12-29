#!/usr/bin/env bash
# PreToolUse hook: the GitHub MCP tools that write may target only
# repositories owned by alunduil's accounts. Only the user posts to
# other owners' repositories. It doesn't see `gh` in Bash.
#
# Exit 0 = allow; exit 2 = block (per Claude Code's hook protocol).
# Other non-zero is non-blocking, so parse failures exit 2 explicitly
# to fail closed.
#
# The `matcher` in hooks/hooks.json selects the tools that write; this
# script checks only the owner they name.

set -euo pipefail

allowed_owners=(alunduil dungeon-studio qua-world)

block() {
  printf 'Blocked by %s: %s\n' "${BASH_SOURCE[0]}" "$1" >&2
  shift
  [ "$#" -eq 0 ] || printf '%s\n' "$@" >&2
  exit 2
}

input="$(cat)"

# create_repository names its owner in `organization`. A call without
# either field acts on the authenticated account.
if ! owner="$(jq -r '.tool_input.owner // .tool_input.organization // "" | ascii_downcase' <<<"$input")"; then
  block 'failed to parse PreToolUse JSON.'
fi

[ -n "$owner" ] || exit 0

for allowed in "${allowed_owners[@]}"; do
  [ "$owner" = "$allowed" ] && exit 0
done

block "only the user writes to repositories owned by $owner." \
  'Give the user the text to post instead. If the need is for an upstream change, track it in an issue on one of these owners: '"${allowed_owners[*]}"'.'
