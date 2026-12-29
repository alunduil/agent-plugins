#!/usr/bin/env bats
bats_require_minimum_version 1.5.0

setup() {
  FIXTURES="$BATS_TEST_DIRNAME/fixtures/require_draft_pr"
  HOOK="$BATS_TEST_DIRNAME/../scripts/require-draft-pr.sh"
}

run_fixture() {
  run "$HOOK" <"$FIXTURES/$1.json"
}

@test "allows create_pull_request with draft=true" {
  run_fixture create_pr_draft_true
  [ "$status" -eq 0 ]
}

@test "blocks create_pull_request with draft=false" {
  run_fixture create_pr_draft_false
  [ "$status" -eq 2 ]
  [[ "$output" == *"must be opened as drafts"* ]]
}

@test "blocks create_pull_request without draft field" {
  run_fixture create_pr_no_draft
  [ "$status" -eq 2 ]
}

@test "blocks create_pull_request with draft=null" {
  run_fixture create_pr_draft_null
  [ "$status" -eq 2 ]
}

# `jq -r` collapses string "true" and boolean true to "true". Locked in
# so a future tightening (e.g. `jq -e 'type == "boolean"'`) has to flip this.
@test "allows create_pull_request with draft=\"true\" string" {
  run_fixture create_pr_draft_string_true
  [ "$status" -eq 0 ]
}

@test "allows copilot variant with draft=true" {
  run_fixture copilot_draft_true
  [ "$status" -eq 0 ]
}

@test "blocks copilot variant with draft=false" {
  run_fixture copilot_draft_false
  [ "$status" -eq 2 ]
}

@test "allows unrelated tool calls" {
  run_fixture unrelated_tool
  [ "$status" -eq 0 ]
}

@test "allows empty input gracefully" {
  run_fixture empty_object
  [ "$status" -eq 0 ]
}

# Locks in fail-closed on malformed input: exits 2 (block), not 1
# (warning). Guards against schema drift letting PRs through.
@test "blocks on malformed JSON" {
  run_fixture malformed
  [ "$status" -eq 2 ]
}

@test "blocks update_pull_request with draft=false" {
  run_fixture update_pr_draft_false
  [ "$status" -eq 2 ]
  [[ "$output" == *"marks a PR ready"* ]]
}

@test "allows update_pull_request with draft=true" {
  run_fixture update_pr_draft_true
  [ "$status" -eq 0 ]
}

@test "allows update_pull_request without draft field" {
  run_fixture update_pr_no_draft
  [ "$status" -eq 0 ]
}
