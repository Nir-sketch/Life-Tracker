#!/bin/bash
# ─────────────────────────────────────────────
#  Life Tracker — one-click deploy to GitHub
#  Run this whenever you want to publish updates
# ─────────────────────────────────────────────

set -e

cd "$(dirname "$0")"

# Check git is set up
if ! git remote get-url origin &>/dev/null; then
  echo ""
  echo "❌  No GitHub remote found."
  echo "    Please follow the SETUP INSTRUCTIONS in SETUP.md first."
  echo ""
  exit 1
fi

echo ""
echo "🚀  Deploying Life Tracker..."
echo ""

git add -A
git commit -m "Update $(date '+%Y-%m-%d %H:%M')" 2>/dev/null || echo "   (nothing new to commit)"
git push origin main

echo ""
echo "✅  Done! Your app will be live in ~30 seconds."
echo "    Visit your GitHub Pages URL to see the update."
echo ""
