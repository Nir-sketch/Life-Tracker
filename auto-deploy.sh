#!/bin/bash
# Auto-deploy Life Tracker — runs daily via cron
cd "$(dirname "$0")"

# Only push if there are changes
git add -A
if git diff-index --quiet HEAD --; then
  echo "$(date): No changes to deploy."
else
  git commit -m "Auto-update $(date '+%Y-%m-%d %H:%M')"
  git push origin main
  echo "$(date): Deployed successfully."
fi
