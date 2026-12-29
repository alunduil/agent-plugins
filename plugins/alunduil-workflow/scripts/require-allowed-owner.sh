#!/usr/bin/env bash
# PreToolUse hook: the GitHub MCP tools that write may target only
# repositories owned by alunduil's account and organizations. This hook
# doesn't see `gh` in Bash.
#
# Exit 0 = allow; exit 2 = block (per Claude Code's hook protocol).
# Other non-zero is non-blocking, so parse failures exit 2 explicitly
# to fail closed.
#
# The `matcher` in hooks/hooks.json selects the tools that write; this
# script checks only the owner they name. fork_repository is left out:
# its `owner` is the upstream repository's, and the fork lands in the
# user's account.

set -euo pipefail

allowed_owners=(alunduil dungeon-studio qua-world)

block() {
  printf 'Blocked by %s: %s\n' "${BASH_SOURCE[0]}" "$1" >&2
  shift
  [ "$#" -eq 0 ] || printf '%s\n' "$@" >&2
  exit 2
}

input="$(cat)"

# The other write tools require `owner`. create_repository takes an
# optional `organization` instead, and without it creates the
# repository in the authenticated account.
if ! owner="$(jq -r '.tool_input.owner // .tool_input.organization // "" | ascii_downcase' <<<"$input")"; then
  block 'failed to parse PreToolUse JSON.'
fi

[ -n "$owner" ] || exit 0

for allowed in "${allowed_owners[@]}"; do
  [ "$owner" = "$allowed" ] && exit 0
done

owner_list="$(printf '%s, ' "${allowed_owners[@]}")"
block "only the user writes to repositories owned by $owner." \
  'Give the user the text to post instead. To track an upstream change, file an issue in a repository owned by one of: '"${owner_list%, }"'.'
