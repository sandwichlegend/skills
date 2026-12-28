#!/usr/bin/env bash
# Merge mattpocock/skills, keeping only the skills this fork ships.
# Stops before committing. See upstream-sync.md for what to check.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

# Upstream skills this fork leaves out, by upstream's path.
cut=(
  skills/engineering/ask-matt
  skills/engineering/implement
  skills/engineering/implement-spec
  skills/engineering/wizard
  skills/productivity/handoff
  skills/productivity/teach
  skills/productivity/to-questionnaire
  skills/productivity/wait-what
)

[ -z "$(git status --porcelain)" ] || { echo "Commit or stash your changes first." >&2; exit 1; }
git remote get-url upstream >/dev/null 2>&1 ||
  git remote add upstream https://github.com/mattpocock/skills.git
# With an upstream remote, gh would otherwise target Matt's repo for PRs and issues.
gh repo set-default sandwichlegend/skills
git fetch --no-tags upstream

if git merge-base --is-ancestor upstream/main HEAD; then
  echo "Already up to date with upstream."
  exit 0
fi

base=$(git merge-base HEAD upstream/main)
echo "Upstream changes to shipped skills since $(git rev-parse --short "$base"):"
git --no-pager log --no-merges --format='  %h %s' "$base..upstream/main" -- \
  skills/engineering skills/productivity "${cut[@]/#/:!}"

# Git follows the engineering -> pocock rename for skills that exist here.
git -c merge.directoryRenames=false merge -X find-renames=40% --no-ff --no-commit upstream/main >/dev/null || true
git rev-parse -q --verify MERGE_HEAD >/dev/null || { echo "The merge did not start." >&2; exit 1; }
# Upstream owns only these buckets. Everything else stays as this fork has it.
not_upstreams=(. ':!skills/engineering' ':!skills/pocock' ':!skills/productivity')
git rm -rfq -- "${not_upstreams[@]}"
git checkout -q HEAD -- "${not_upstreams[@]}"
git rm -rfq --ignore-unmatch -- "${cut[@]}"

echo
echo "Conflicts to resolve:"
git --no-pager diff --name-only --diff-filter=U | sed 's/^/  /'
# New upstream skills arrive under their upstream path.
git ls-files skills/engineering | sort -u | sed 's/^/  move to skills\/pocock: /'
