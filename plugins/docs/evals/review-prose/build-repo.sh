#!/usr/bin/env bash
# Builds the case workspace: a repository whose `main` holds the listener
# before the change, and whose checked-out branch adds one commit with the
# <variant> fixture and the source repository's commit message.
#
# Usage: build-repo.sh <short|long>
set -euo pipefail

variant="$1"
fixtures="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/fixtures"
target=terraform/alunduil/truenas_syslog.alloy.tftpl

git init --quiet --initial-branch=main
# The eval gives the workspace a fresh HOME with no git identity, and the
# commits below need one.
git config user.name eval
git config user.email eval@example.invalid
mkdir -p "$(dirname "$target")"
cp "$fixtures/base.alloy.tftpl" "$target"
git add "$target"
git commit --quiet --message "Add the TrueNAS syslog listener"

git switch --quiet --create fix-syslog-connection
cp "$fixtures/$variant.alloy.tftpl" "$target"
git commit --quiet --all --file "$fixtures/commit-message.txt"
