# Sourced by every bash a CI job starts (.github/workflows/ci.yml's BASH_ENV), the game repos' own scripts too: git's
# clone, fetch, ls-remote, pull and submodule update are tried up to 3 times, each cut off after 150 s, so a fetch
# from GitHub that hangs fails a try, not the job. git alone waits 5 minutes for a connection that never comes (curl's
# own connect timeout: "SSL connection timeout") and fails. A whole fetch-and-patch step takes under 80 s.
#
# A submodule update tried again is forced: a try cut off between a submodule's clone and its checkout leaves its folder
# empty, and where the fork's main is the commit pinned, the next update takes it as checked out and succeeds.
#
# A command that fails all 3 tries is written to $RUNNER_TEMP/git-fetch-failed, a line each: tools/ci_red_on_base.sh
# reads a check that failed with one as GitHub's red, not the change's. Every other git command runs as it is.
git() {
  local i=1 j sub
  while [[ $i -le $# ]]; do
    case "${!i}" in
      -C | -c) i=$((i + 2)) ;;
      -*) i=$((i + 1)) ;;
      *) break ;;
    esac
  done
  sub="${!i:-}"
  if [[ $sub == submodule ]]; then   # only its update fetches: a foreach or a status runs once
    j=$((i + 1))
    while [[ $j -le $# && "${!j}" == -* ]]; do j=$((j + 1)); done
    [[ "${!j:-}" == update ]] || sub=
  fi
  case "$sub" in
    clone | fetch | ls-remote | pull | submodule) ;;
    *) command git "$@"; return ;;
  esac
  local try status
  for try in 1 2 3; do
    timeout 150 git "$@" && return 0
    status=$?
    [[ $status != 124 ]] || echo "git $sub: no answer in 150 s" >&2
    [[ $try != 3 ]] || break
    [[ $sub != submodule || $try != 1 ]] || set -- "${@:1:j}" --force "${@:j+1}"
    echo "::warning::git $sub failed (try $try of 3, exit $status): again in $((try * 15)) s" >&2
    sleep $((try * 15))
  done
  [[ -z "${RUNNER_TEMP:-}" ]] || echo "git $*" >> "$RUNNER_TEMP/git-fetch-failed"
  return "$status"
}
