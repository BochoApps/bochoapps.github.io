#!/usr/bin/env bash
# Puts bochoapps.com together in OUT: this repo's committed files plus the site/ folder of every repo in fronts.txt.
#   bash publish/assemble.sh OUT              fronts cloned from GitHub (what the workflow does)
#   bash publish/assemble.sh OUT --local DIR  fronts taken from DIR/<repo> as they are on disk, to preview
set -euo pipefail
out=${1:?output folder}; local_dir=""
if [ "${2:-}" = "--local" ]; then local_dir=$(cd "${3:?folder with the front repos}" && pwd); fi
fail() { echo "error: $*" >&2; exit 1; }
[ ! -e "$out" ] || [ -z "$(ls -A "$out")" ] || fail "$out is not empty"
mkdir -p "$out"; out=$(cd "$out" && pwd)
cd "$(dirname "$0")/.."
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

git archive HEAD | tar -x -C "$out"
rm -rf "$out/.github" "$out/publish" "$out/README.md"

while read -r repo folders; do
  if [[ -z "$repo" || "$repo" == \#* ]]; then continue; fi
  if [ -n "$local_dir" ]; then src="$local_dir/$repo/site"
  else
    git clone -q --depth 1 "https://github.com/BochoApps/$repo.git" "$tmp/$repo" < /dev/null
    src="$tmp/$repo/site"
  fi
  owned=0
  for folder in $folders; do
    [ -f "$src/$folder/index.html" ] || fail "$repo has no site/$folder/index.html"
    # A folder still kept in this repo must be the same: two different versions would hide a mistake.
    if [ -e "$out/$folder" ]; then
      diff -r "$out/$folder" "$src/$folder" || fail "$folder is also in this repo, and it is different"
    fi
    mkdir -p "$out/$folder" && cp -R "$src/$folder/." "$out/$folder/"
    owned=$((owned + $(find "$src/$folder" -type f | wc -l)))
  done
  [ "$owned" -eq "$(find "$src" -type f | wc -l)" ] || fail "$repo has files outside its folders: $folders"
  echo "added $repo: $folders ($owned files)"
done < publish/fronts.txt

for must in index.html es/index.html style.css theme.js CNAME ads.txt app-ads.txt .well-known/assetlinks.json; do
  [ -f "$out/$must" ] || fail "missing $must"
done
echo "assembled $(find "$out" -type f | wc -l) files"
