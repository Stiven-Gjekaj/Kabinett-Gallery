#!/usr/bin/env bash
# Checks the submission of a pull request: check.sh NUMBER
#
# This script comes from the main branch. It reads the files of the pull
# request as data only, and it never runs them.
set -euo pipefail
cd "$(dirname "$0")/.."
number=$1
[[ $number =~ ^[0-9]+$ ]]

work=$(mktemp -d)
git fetch -q --no-tags --depth 2 origin "refs/pull/$number/merge"
merge=$(git rev-parse FETCH_HEAD)

# Look at the raw change first. A submission can hold a .gitattributes file or
# a submodule, and these would hide a change from the next step.
git diff --raw --no-renames --no-abbrev "$merge^1" "$merge" > "$work/raw"
while IFS=$'\t' read -r meta path; do
  read -r _ mode _ <<< "$meta"
  if [[ ! $path =~ ^(types|checklists)/[a-z0-9][a-z0-9-]*\.json$ ]]; then
    printf 'Problem: a submission cannot change the file %q\n' "$path"
    exit 1
  fi
  if [ "$mode" != 100644 ] && [ "$mode" != 000000 ]; then
    printf 'Problem: %q is not a plain file\n' "$path"
    exit 1
  fi
done < "$work/raw"

mkdir "$work/before" "$work/after"
git archive "$merge^1" | tar -x -C "$work/before"
git archive "$merge" | tar -x -C "$work/after"

"$VALIDATOR" submission --before "$work/before" --after "$work/after" \
  --built-in "$BUILT_IN" --number "$AUTHOR_NUMBER" --login "$AUTHOR_LOGIN"
