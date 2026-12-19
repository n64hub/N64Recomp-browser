#!/usr/bin/env bash
# Whether a CI job's failed check is the change's or was already there: run by the last step of each game's patch job
# (.github/workflows/ci.yml, dkr-patches to wwf-patches) once one of its check steps (ids check1, check2...: each
# continue-on-error) has failed, as
#
#   tools/ci_red_on_base.sh <job id>          BASE=<the commit the change is measured against>
#
# Those jobs check this repo's patches against another repo's main (a game fork's, a recomp's), which moves by itself:
# a commit there that stops its own patches applying over this repo's makes every PR here red, whatever it changes, as
# rush-2049-recomp's runtime patches did, written for its own older pin of this repo. So the job's check steps, as this
# commit's workflow has them, run again over a checkout of BASE (a PR's base, a push's commit before it), in a temporary
# directory of their own, with the other repo's main as it is now. Red there too: main is already red, not because of
# this change, which passes with a warning that names the job (that job's work is fixing it where the job says, in the
# other repo). Green there: this change made it red, and it fails. A base that can't be fetched (retried) or checked
# out fails it too.
#
# A check that failed over a fetch from GitHub that failed every try (tools/ci_git_retry.sh writes it down) never got
# to check anything, so the steps first run again over this commit: green, it passes. GitHub failing a fetch over the
# base, or again here, fails it saying so, for a rerun once GitHub answers: GitHub's red, not the change's.
set -u
job="$1"
workflow="$GITHUB_WORKSPACE/.github/workflows/ci.yml"
fail() { echo "::error::$job: $1"; exit 1; }
[[ -n "${BASE:-}" ]] || fail "no base commit to compare with: the change's own failure stands"
steps="$(mktemp -d)"
JOB="$job" STEPS="$steps" python3 - "$workflow" <<'PY' || fail "can't read its check steps from the workflow"
import os, sys, yaml
job = yaml.safe_load(open(sys.argv[1]))["jobs"][os.environ["JOB"]]
n = 0
for step in job["steps"]:
    if str(step.get("id", "")).startswith("check") and "run" in step:
        n += 1
        open(f"{os.environ['STEPS']}/{n:02d}.sh", "w").write(step["run"])
sys.exit(0 if n else 1)
PY
# checks <commit> <what>: the check steps over a checkout of <commit>, in a temporary directory of their own; red
# says whether one failed, fetches what GitHub failed to give them.
checks() {
  local tree temp script
  tree="$(mktemp -d)/tree" temp="$(mktemp -d)"
  git -C "$GITHUB_WORKSPACE" worktree add -q --detach "$tree" "$1" || fail "can't check out $2 $1"
  red=""
  for script in "$steps"/*.sh; do
    echo "::group::$(basename "$script" .sh) over $2 $1"
    (cd "$tree" && GITHUB_WORKSPACE="$tree" RUNNER_TEMP="$temp" bash --noprofile --norc -eo pipefail "$script") || red=1
    echo "::endgroup::"
  done
  fetches="$(cat "$temp/git-fetch-failed" 2>/dev/null)"
}
if [[ -s "${RUNNER_TEMP:-}/git-fetch-failed" ]]; then
  echo "::warning::$job: GitHub failed a fetch every try, so the checks run again: $(head -1 "$RUNNER_TEMP/git-fetch-failed")"
  checks "$(git -C "$GITHUB_WORKSPACE" rev-parse HEAD)" "this commit"
  if [[ -z "$red" ]]; then
    echo "::warning::$job is green over this commit on a second go: its red was GitHub's fetch, not this change. It passes."
    exit 0
  fi
  [[ -z "$fetches" ]] || fail "GitHub failed a fetch again, so nothing was checked: GitHub's red, not this change's. Rerun the job once it answers: $(head -1 <<< "$fetches")"
fi
# Retried: a 403 or a 504 from GitHub for a minute or two shouldn't leave a failure that is GitHub's standing.
for wait in 15 30 60 120 0; do
  git -C "$GITHUB_WORKSPACE" fetch -q --depth 1 origin "$BASE" && break
  [[ $wait == 0 ]] && fail "can't fetch the base $BASE: the change's own failure stands"
  echo "::warning::$job: fetching the base $BASE failed: again in $wait s"
  sleep "$wait"
done
checks "$BASE" "the base"
if [[ -n "$red" && -n "$fetches" ]]; then
  fail "GitHub failed a fetch over the base, so the base wasn't checked: GitHub's red, not necessarily this change's. Rerun the job once it answers: $(head -1 <<< "$fetches")"
elif [[ -n "$red" ]]; then
  echo "::warning::$job is red over the base $BASE too, so this change didn't make it red: it passes. The job's own comment says where its fix goes."
  exit 0
fi
fail "green over the base $BASE and red here: this change made it red"
