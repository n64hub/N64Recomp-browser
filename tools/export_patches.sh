#!/usr/bin/env bash
# Writes patches/<name>.patch for every project in patches/patches.txt: the diff from the upstream commit its fork is
# on to the fork commit forks.txt names (for plume, hlslpp and N64Recomp, the one rt64's or N64ModernRuntime's fork
# commit points at), without the fork's README, COPYING (an upstream license merged in), .gitmodules and submodule
# pointers. A patch for a newer layout of upstream (patches/moved.txt) is made the same way from the fork commit its
# row names. Run it after every change to forks.txt, moved.txt or an upstream commit in patches.txt; CI checks that
# the patches match.
#
#   bash tools/export_patches.sh [<work dir>]   fetches into <work dir>; without one, a temporary one removed at the end
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
if [[ $# -ge 1 ]]; then work="$1"; else work="$(mktemp -d)"; trap 'rm -rf "$work"' EXIT; fi
mkdir -p "$work"

fetch() { # <dir> <url> <commit>...
    local dir="$1" url="$2"; shift 2
    [[ -d "$dir/.git" ]] || git init -q "$dir"
    git -C "$dir" -c protocol.version=2 fetch -q --depth 1 --filter=blob:none "$url" "$@"
}

declare -A commit
while read -r name url sha; do commit[$name]="$sha"; done < <(grep -v '^#' "$root/forks.txt" | grep .)

{
    grep -v '^#' "$root/patches/patches.txt" | grep . | awk '{ print $1, $2, $3, $4, "-" }'
    grep -v '^#' "$root/patches/moved.txt" | grep . | awk '{ print $1, $2, $3, $4, $5 }'
} | while read -r name path fork base tip; do
    top="${path%%/*}"
    if [[ "$tip" != - ]]; then  # a newer layout's patch: its own fork commit (moved.txt)
        :
    elif [[ "$path" == "$top" ]]; then
        tip="${commit[$top]}"
    else  # a fork inside another: the commit the outer fork points at
        fetch "$work/$top" "$(grep -E "^$top " "$root/forks.txt" | awk '{print $2}')" "${commit[$top]}"
        tip="$(git -C "$work/$top" ls-tree "${commit[$top]}" "${path#*/}" | awk '{print $3}')"
    fi
    fetch "$work/$name" "$fork" "$tip" "$base"
    {
        echo "$name: $fork $tip"
        echo "on upstream $base (tools/export_patches.sh)"
        echo
        git -C "$work/$name" diff --binary --no-renames --ignore-submodules=all "$base" "$tip" -- . \
            ':(exclude)README.md' ':(exclude)Readme.md' ':(exclude)COPYING' ':(exclude).gitmodules' ':(exclude).github'
    } > "$root/patches/$name.patch"
    echo "$name: $(grep -c '^diff --git' "$root/patches/$name.patch") files, $base..$tip"
done
