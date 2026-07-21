#!/usr/bin/env bash
#
# deploy.sh — publish this folder to GitHub Pages.
# Usage:  ./deploy.sh [repo-name]
# Default repo name is "property-planner".
#
# Requires: git, and the GitHub CLI (gh) authenticated via `gh auth login`.

set -euo pipefail

REPO_NAME="${1:-property-planner}"

echo "==> Checking prerequisites"
command -v git >/dev/null || { echo "ERROR: git is not installed."; exit 1; }
command -v gh  >/dev/null || { echo "ERROR: GitHub CLI (gh) is not installed. Install it, then run: gh auth login"; exit 1; }

if ! gh auth status >/dev/null 2>&1; then
  echo "ERROR: GitHub CLI is not authenticated. Run:  gh auth login"
  exit 1
fi

# Make sure index.html exists
if [ ! -f "index.html" ]; then
  echo "ERROR: index.html not found in this folder. Put the dashboard file here first."
  exit 1
fi

GH_USER="$(gh api user --jq .login)"
echo "==> Authenticated as: $GH_USER"
echo "==> Target repo:      $GH_USER/$REPO_NAME"

echo "==> Initialising git repo (if needed)"
if [ ! -d ".git" ]; then
  git init
  git branch -M main
fi

echo "==> Committing files"
git add index.html README.md LICENSE .gitignore 2>/dev/null || git add index.html
git commit -m "Add property planner dashboard" || echo "(nothing new to commit)"

echo "==> Creating GitHub repo and pushing"
if gh repo view "$GH_USER/$REPO_NAME" >/dev/null 2>&1; then
  echo "    Repo already exists — pushing to it."
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$GH_USER/$REPO_NAME.git"
  git push -u origin main
else
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
fi

echo "==> Enabling GitHub Pages (main branch, root)"
# Try to enable Pages via API. Requires a token with the right scope.
if gh api -X POST "repos/$GH_USER/$REPO_NAME/pages" \
     -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1; then
  echo "    Pages enabled via API."
else
  echo "    NOTE: Could not enable Pages automatically (token scope may be missing)."
  echo "    Do this once by hand:"
  echo "      1. Go to https://github.com/$GH_USER/$REPO_NAME/settings/pages"
  echo "      2. Source: 'Deploy from a branch' -> branch 'main' -> folder '/ (root)' -> Save"
fi

URL="https://$GH_USER.github.io/$REPO_NAME/"
echo ""
echo "==> Done. Your site will be live shortly at:"
echo "    $URL"
echo ""
echo "==> Waiting for the Pages build (this can take 1-2 minutes)..."
for i in $(seq 1 20); do
  sleep 15
  CODE="$(curl -s -o /dev/null -w '%{http_code}' "$URL" || echo 000)"
  echo "    check $i: HTTP $CODE"
  if [ "$CODE" = "200" ]; then
    echo "==> LIVE: $URL"
    exit 0
  fi
done
echo "==> Still building. Check $URL again in a couple of minutes."
