#!/bin/bash
# ─────────────────────────────────────────────────────────
#  Life Tracker — ONE-TIME GitHub Setup Script
#  Run this once to connect your app to GitHub Pages
# ─────────────────────────────────────────────────────────

set -e

cd "$(dirname "$0")"

echo ""
echo "═══════════════════════════════════════════"
echo "  🏆  Life Tracker — GitHub Setup"
echo "═══════════════════════════════════════════"
echo ""

# ── Step 1: Clean up any broken git state ──
if [ -d ".git" ]; then
  echo "🗑   Removing old/broken git setup..."
  rm -rf .git
fi

# ── Step 2: Initialize git ──
echo "📁  Initializing git repository..."
git init -b main
git config user.name "$(id -F 2>/dev/null || echo 'Life Tracker')"
git config user.email "nir18188@gmail.com"

# ── Step 3: Stage all files ──
echo "📄  Staging all files..."
git add -A
git commit -m "Initial commit: Life Tracker PWA"
echo ""
echo "✅  Local git setup complete!"
echo ""

# ── Step 4: Get GitHub repo URL ──
echo "───────────────────────────────────────────"
echo "  Now connect to GitHub"
echo "───────────────────────────────────────────"
echo ""
echo "1. Go to:  https://github.com/new"
echo "2. Repo name: life-tracker (or anything)"
echo "3. Set to PUBLIC"
echo "4. Do NOT add README, .gitignore, or license"
echo "5. Click 'Create repository'"
echo ""
echo "Paste the repo URL here (e.g. https://github.com/yourname/life-tracker.git):"
read -r REPO_URL

if [ -z "$REPO_URL" ]; then
  echo ""
  echo "❌  No URL entered. Run this script again when ready."
  exit 1
fi

# ── Step 5: Push to GitHub ──
echo ""
echo "🚀  Pushing to GitHub..."
echo ""
echo "When prompted for a password, use a Personal Access Token:"
echo "  → Go to: https://github.com/settings/tokens/new"
echo "  → Note: 'Life Tracker' | Expiration: No expiration"
echo "  → Check 'repo' scope, click Generate, copy the token"
echo "  → Paste it as your password (it won't show as you type)"
echo ""

git remote add origin "$REPO_URL"
git push -u origin main

echo ""
echo "═══════════════════════════════════════════"
echo "  🎉  Almost done! One last step:"
echo "═══════════════════════════════════════════"
echo ""
echo "Enable GitHub Pages:"
echo "  1. Go to your repo on GitHub"
echo "  2. Click Settings → Pages (left sidebar)"
echo "  3. Under Source, select: GitHub Actions"
echo "  4. Click Save"
echo ""
echo "Your app will be live in ~60 seconds at:"
REPO_NAME=$(basename "$REPO_URL" .git)
REPO_OWNER=$(echo "$REPO_URL" | sed 's|https://github.com/||' | cut -d'/' -f1)
echo "  👉  https://$REPO_OWNER.github.io/$REPO_NAME"
echo ""
echo "📱  Open that URL in Safari/Chrome on your phone"
echo "    and install it as an app!"
echo ""
echo "🔄  Future updates: just run  bash deploy.sh"
echo ""
