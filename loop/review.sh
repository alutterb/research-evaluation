#!/bin/sh
# Send one chunk to the reviewer and save its review.
#
# Usage, from the repo root:
#   loop/review.sh <chunk.md> <round> [context files...]
#
# The reviewer is Gemini 4 Neon at xhigh effort, reached through OpenRouter and run by
# OpenCode as the read-only agent in loop/reviewer-opencode.json (it can read, grep and
# glob, and run `lake build`; it cannot edit). It is given the instructions in
# loop/reviewer-prompt.md, the chunk path, this round's Lean build log and the context
# paths, and nothing else. The review is written once to
# reviews/<chunk name>-round<round>.md and never edited.
set -eu

chunk=$1
round=$2
shift 2
name="$(basename "$chunk" .md)-round$round"
out="reviews/$name.md"
log="reviews/$name-lake-build.txt"

if [ -e "$out" ]; then
  echo "$out already exists; a review is never overwritten" >&2
  exit 1
fi
mkdir -p reviews

# Put the Lean toolchain named in lean/lean-toolchain on PATH, so that
# `lake build --dir=lean` works from the repo root, for this script and for the reviewer.
PATH="$(dirname "$(cd lean && "$HOME/.elan/bin/elan" which lake)"):$PATH"
export PATH

# Everything saved goes through this: strip terminal colour codes, turn this machine's
# absolute paths into repo-relative ones, and drop the list of this machine's own tool rules
# that OpenCode prints when the reviewer tries a command it is not allowed to run.
clean() {
  sed -e 's/\x1b\[[0-9;]*m//g' -e "s|$PWD/||g" -e "s|$HOME|~|g" \
      -e 's/Here are some of the relevant rules \[.*\]/(rule list omitted)/'
}

# Record the Lean build as it stands for this round.
lake build --dir=lean 2>&1 | clean > "$log"

message="$(cat loop/reviewer-prompt.md)

Chunk to review: $chunk
Review round: $round
Lean build log for this round: $log
Context files: $*"

# Without `< /dev/null`, `opencode run` waits on stdin.
# OpenCode caps a reply at 32,000 output tokens unless told otherwise, and the reviewer's thinking
# counts toward that. Twice it thought up to the cap and had no room left to write the review, so
# the cap is raised to the model's own limit.
raw=$(mktemp)
OPENCODE_DISABLE_CLAUDE_CODE=1 OPENCODE_DISABLE_EXTERNAL_SKILLS=1 \
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=65536 \
OPENCODE_CONFIG_CONTENT="$(cat loop/reviewer-opencode.json)" \
  opencode run --pure --agent reviewer --model openrouter/google/gemini-4-neon --variant xhigh "$message" \
  < /dev/null 2>&1 | clean > "$raw"

# Keep the output as a review only if the reviewer finished with a score.
if ! grep -q '^SCORE:' "$raw"; then
  echo "no SCORE line; the raw output is in $raw" >&2
  exit 1
fi
mv "$raw" "$out"
grep '^SCORE:' "$out" | tail -n 1
