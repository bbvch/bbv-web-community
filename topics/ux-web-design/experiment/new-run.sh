#!/usr/bin/env bash
# Create a clean project for one experiment run.
#
# Usage:  experiment/new-run.sh <A|B> <run-number>
# Env:    RUNS_DIR   where runs are created (default: ../ux-web-design-runs, outside this repo
#                    so the agent can't read the meeting material)
#         SKILL_REF  git ref of anthropics/skills to use for condition B (default: main).
#                    The resolved commit hash is recorded in RUN_INFO.md.
set -euo pipefail

condition="${1:?condition A or B}"
number="${2:?run number}"
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
runs_dir="${RUNS_DIR:-$repo/../ux-web-design-runs}"
run_id="${condition}${number}"
target="$runs_dir/$run_id"

case "$condition" in A | B) ;; *)
  echo "condition must be A or B" >&2
  exit 1
  ;;
esac
[ -e "$target" ] && {
  echo "$target already exists" >&2
  exit 1
}

mkdir -p "$target"
cp -R "$repo/experiment/starter/." "$target/"

{
  echo "# Run $run_id"
  echo
  echo "- Created: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Condition: $condition"
  echo "- Repo commit: $(git -C "$repo" rev-parse --short HEAD 2>/dev/null || echo "none yet")"
  echo "- Spec sha256: $(shasum -a 256 "$repo/experiment/design-spec.md" | cut -c1-12)"
} >"$target/RUN_INFO.md"

if [ "$condition" = "B" ]; then
  cp "$repo/experiment/design-spec.md" "$target/DESIGN.md"
  tmp="$(mktemp -d)"
  git clone --quiet https://github.com/anthropics/skills.git "$tmp/skills"
  git -C "$tmp/skills" checkout --quiet "${SKILL_REF:-main}"
  mkdir -p "$target/.claude/skills"
  cp -R "$tmp/skills/skills/frontend-design" "$target/.claude/skills/frontend-design"
  echo "- Skill commit (anthropics/skills): $(git -C "$tmp/skills" rev-parse HEAD)" >>"$target/RUN_INFO.md"
  rm -rf "$tmp"
fi

echo "Created $target"
echo "Next: cd \"$target\" && pnpm install, start a fresh agent session, paste the prompt from the Experiment section of the site (Prompt A or Prompt B)"
