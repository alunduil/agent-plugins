#!/usr/bin/env bats

setup() {
  script="$BATS_TEST_DIRNAME/validate-manifests"
  plugin="$BATS_TEST_TMPDIR/example"
  mkdir -p "$plugin/.claude-plugin"
}

write_manifest() {
  printf '%s\n' "$1" >"$plugin/.claude-plugin/plugin.json"
}

@test "passes a manifest whose only warning is the missing version" {
  write_manifest '{"name": "example", "description": "An example.", "author": {"name": "A"}}'
  run "$script" "$plugin/.claude-plugin/plugin.json"
  [ "$status" -eq 0 ]
}

@test "fails a manifest with another warning" {
  write_manifest '{"name": "example", "description": "An example.", "author": {"name": "A"}, "bogus": 1}'
  run "$script" "$plugin/.claude-plugin/plugin.json"
  [ "$status" -eq 1 ]
  [[ $output == *bogus* ]]
  [[ $output != *"No version specified"* ]]
}

@test "fails a manifest with an error" {
  write_manifest '{"name": 1}'
  run "$script" "$plugin/.claude-plugin/plugin.json"
  [ "$status" -eq 1 ]
}
