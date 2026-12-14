#!/usr/bin/env bash
# The definitions a project's options add with Emscripten, as -D flags, for CI's jobs that compile a game fork's files
# syntax only, as a page compiles them, without configuring the project: each `if (<option> OR RT64_WGSL)` or
# `if (<option> OR EMSCRIPTEN)` block of the given CMakeLists.txt files (patched: the options are the web support's)
# and the <name>=1 definitions in it. A list kept by hand beside them fell behind the options as they were added, and
# code behind a newer one went unchecked: a game fork's merged rt64_state.cpp called a function of upstream's that its
# own rt64 doesn't have, inside RT64_INTERPOLATE_RECT_SCROLLS, and only the page's build found it.
#
#   tools/ci_web_options.sh [--without <option>]... <CMakeLists.txt>...
#
# What a project turns on with Emscripten otherwise (RT64_WGSL itself, RT64_PACKED_RSP_INPUTS, which it sets as an
# option, and the frontend's RT64_PREBUILT_SHADERS) the job still passes itself.
set -euo pipefail
without=()
while [[ "${1:-}" == --without ]]; do
    without+=("$2")
    shift 2
done
[[ $# -gt 0 ]] || { echo "usage: $0 [--without <option>]... <CMakeLists.txt>..." >&2; exit 2; }
awk '/^[ \t]*if[ \t]*\([ \t]*[A-Za-z0-9_]+[ \t]+OR[ \t]+(RT64_WGSL|EMSCRIPTEN)[ \t]*\)/ { on = 1; next }
     on && /compile_definitions/ {
         while (match($0, /[A-Za-z0-9_]+=1/)) { print "-D" substr($0, RSTART, RLENGTH); $0 = substr($0, RSTART + RLENGTH) }
     }
     /^[ \t]*endif/ { on = 0 }' "$@" | sort -u | while read -r flag; do
    skip=0
    for option in ${without[@]+"${without[@]}"}; do
        [[ "$flag" != "-D$option=1" ]] || skip=1
    done
    [[ $skip == 1 ]] || echo "$flag"
done
