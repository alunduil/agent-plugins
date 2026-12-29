#!/usr/bin/env bats
bats_require_minimum_version 1.5.0

setup() {
  FIXTURES="$BATS_TEST_DIRNAME/fixtures/require_allowed_owner"
  HOOK="$BATS_TEST_DIRNAME/../scripts/require-allowed-owner.sh"
  HOOKS_JSON="$BATS_TEST_DIRNAME/../hooks/hooks.json"
}

run_fixture() {
  run "$HOOK" <"$FIXTURES/$1.json"
}

matches() {
  jq -e --arg tool "$1" \
    '.hooks.PreToolUse[]
      | select(.hooks[].command | contains("require-allowed-owner"))
      | .matcher as $m | $tool | test("^(" + $m + ")$")' \
    "$HOOKS_JSON" >/dev/null
}

@test "blocks issue_write to another owner" {
  run_fixture issue_write_other
  [ "$status" -eq 2 ]
  [[ "$output" == *"owned by octocat"* ]]
}

@test "blocks add_issue_comment to another owner" {
  run_fixture comment_other
  [ "$status" -eq 2 ]
}

@test "blocks create_repository in another organization" {
  run_fixture create_repo_other_org
  [ "$status" -eq 2 ]
}

@test "allows issue_write to alunduil" {
  run_fixture issue_write_alunduil
  [ "$status" -eq 0 ]
}

@test "allows add_issue_comment to qua-world" {
  run_fixture comment_qua_world
  [ "$status" -eq 0 ]
}

@test "compares owners case-insensitively" {
  run_fixture issue_write_mixed_case
  [ "$status" -eq 0 ]
}

@test "allows create_repository without an organization" {
  run_fixture create_repo_own_account
  [ "$status" -eq 0 ]
}

@test "allows fork_repository of another owner's repository into the authenticated account" {
  run_fixture fork_other_to_own_account
  [ "$status" -eq 0 ]
}

@test "allows fork_repository into qua-world" {
  run_fixture fork_other_to_qua_world
  [ "$status" -eq 0 ]
}

@test "blocks fork_repository into another organization" {
  run_fixture fork_own_to_other_org
  [ "$status" -eq 2 ]
}

@test "blocks on malformed JSON" {
  run_fixture malformed
  [ "$status" -eq 2 ]
}

@test "matcher selects the GitHub MCP tools that write" {
  for tool in issue_write add_issue_comment create_pull_request \
    update_pull_request push_files merge_pull_request \
    pull_request_review_write create_repository fork_repository; do
    matches "mcp__github__$tool"
  done
}

@test "matcher leaves the GitHub MCP read tools alone" {
  for tool in issue_read pull_request_read search_issues \
    list_pull_requests get_file_contents; do
    ! matches "mcp__github__$tool"
  done
}
