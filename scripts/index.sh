#!/usr/bin/env bash
# Writes owners.json and index.json for each merge since the last index.
#
# The account that opened a pull request owns the new files in it. Two merges
# can come close together, so this reads one merge at a time.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)

last=$(git log -1 --first-parent --format=%H -- index.json)
range=HEAD
if [ -n "$last" ]; then range="$last..HEAD"; fi
for commit in $(git rev-list --reverse --first-parent "$range"); do
  author=$(gh api "repos/$GITHUB_REPOSITORY/commits/$commit/pulls" \
    --jq '[.[] | select(.merged_at != null)][0].user | select(. != null) | "\(.id) \(.login)"')
  # A direct change comes from the person who keeps the gallery.
  read -r number login <<< "${author:-$GITHUB_REPOSITORY_OWNER_ID $GITHUB_REPOSITORY_OWNER}"
  rm -rf "$work/tree" && mkdir "$work/tree"
  git archive "$commit" | tar -x -C "$work/tree"
  if [ -f owners.json ]; then cp owners.json "$work/tree/"; fi
  "$VALIDATOR" index --root "$work/tree" --number "$number" --login "$login"
  cp "$work/tree/owners.json" "$work/tree/index.json" .
done
