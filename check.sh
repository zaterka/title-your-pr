#!/usr/bin/env bash
set -euo pipefail

if [ -z "${PR_TITLE:-}" ]; then
  echo "::error::PR title is empty."
  exit 1
fi

if ! echo "$PR_TITLE" | grep -qE "$INPUT_PATTERN"; then
  echo "::error::PR title does not match the required pattern."
  echo "::error::Pattern: $INPUT_PATTERN"
  echo "::error::Got: $PR_TITLE"
  echo "::error::Default pattern expects: type(scope): description"
  echo "::error::Types: feat, fix, docs, style, refactor, test, chore, build, ci, perf, revert"
  exit 1
fi

echo "PR title check passed."
