#!/usr/bin/env bash
# PreToolUse hook: the GitHub MCP tools that write may target only
# repositories owned by alunduil's account and organizations. This hook
# doesn't check `gh` commands run through Bash.
#
# Exit 0 = allow; exit 2 = block (per Claude Code's hook protocol).
# Other non-zero is non-blocking, so parse failures exit 2 explicitly
# to fail closed.
#
# The `matcher` in hooks/hooks.json selects the tools that write; this
# script checks only the owner they write to.

set -euo pipefail

allowed_owners=(alunduil dungeon-studio qua-world)

block() {
  printf 'Blocked by %s: %s\n' "${BASH_SOURCE[0]}" "$1" >&2
  shift
  [ "$#" -eq 0 ] || printf '%s\n' "$@" >&2
  exit 2
}

input="$(cat)"

# create_repository and fork_repository create the repository in the
# optional `organization`, or in the authenticated account without it.
# fork_repository's `owner` is the upstream repository's owner. Every
# other write tool requires `owner`.
if ! owner="$(jq -r '
  .tool_input as $in
  | if .tool_name | test("^mcp__github__(create|fork)_repository$")
    then $in.organization
    else $in.owner
    end
  | . // "" | ascii_downcase' <<<"$input")"; then
  block 'failed to parse PreToolUse JSON.'
fi

[ -n "$owner" ] || exit 0

for allowed in "${allowed_owners[@]}"; do
  [ "$owner" = "$allowed" ] && exit 0
done

owner_list="$(printf '%s, ' "${allowed_owners[@]}")"
block "only the user writes to repositories owned by $owner." \
  'Ask the user to make this change instead. To track an upstream change, file an issue in a repository owned by one of: '"${owner_list%, }"'.'
