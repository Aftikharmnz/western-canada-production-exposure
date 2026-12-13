#!/usr/bin/env bash
set -euo pipefail

# Pages cancels timed-out deployments. Only retry failures that happened
# early in the preceding attempt, excluding time spent waiting between tries.
if (( $(date +%s) - PAGES_STARTED >= 120 )); then
  echo "::error::Pages failed after extended polling. Check the deployment status before rerunning."
  exit 1
fi

sleep "$1"
echo "PAGES_STARTED=$(date +%s)" >> "$GITHUB_ENV"
