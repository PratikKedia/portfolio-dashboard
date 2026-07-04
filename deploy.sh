#!/usr/bin/env bash
# One-command deploy of the portfolio dashboard to GitHub Pages.
# Prereqs: `gh` (GitHub CLI) already authenticated on this Mac, and `git` installed.
# Usage:   cd into this folder, then:  bash deploy.sh   [optional-repo-name]
set -euo pipefail

REPO="${1:-portfolio-dashboard}"

command -v gh  >/dev/null || { echo "❌ GitHub CLI (gh) not found. Install: brew install gh"; exit 1; }
command -v git >/dev/null || { echo "❌ git not found."; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "❌ gh is not authenticated. Run: gh auth login"; exit 1; }

OWNER="$(gh api user -q .login)"
echo "→ Deploying as GitHub user: $OWNER   (repo: $REPO)"

# 1) fresh git repo in this folder
rm -rf .git
git init -q -b main 2>/dev/null || { git init -q; git checkout -q -b main; }
git add -A
EMAIL="$(gh api user -q .email 2>/dev/null || true)"; [ "$EMAIL" = "null" ] && EMAIL=""
git -c user.name="$OWNER" -c user.email="${EMAIL:-$OWNER@users.noreply.github.com}" \
    commit -q -m "Portfolio live dashboard (static site)"

# 2) create the PUBLIC repo from this folder and push
gh repo create "$REPO" --public --source=. --remote=origin --push

# 3) enable GitHub Pages (branch: main, folder: /root)
if echo '{"source":{"branch":"main","path":"/"}}' | gh api -X POST "repos/$OWNER/$REPO/pages" --input - >/dev/null 2>&1; then
  echo "→ GitHub Pages enabled."
else
  echo "→ Pages may already exist or need manual enable (Settings → Pages → Deploy from branch → main → /root)."
fi

echo ""
echo "✅ Done. Your dashboard will be live in ~1 minute at:"
echo "   https://$OWNER.github.io/$REPO/"
echo ""
echo "To update later: edit/replace index.html, then:  git add -A && git commit -m update && git push"
