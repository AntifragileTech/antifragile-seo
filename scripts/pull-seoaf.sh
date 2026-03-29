#!/usr/bin/env bash
# pull-seoaf — pull latest antifragile-seo from GitHub
# Usage: pull-seoaf

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

# Verify this is the right repo
if ! git remote get-url origin 2>/dev/null | grep -q "antifragile-seo"; then
  echo "ERROR: Not in antifragile-seo repo."
  exit 1
fi

# Warn if local uncommitted changes exist
if ! git diff --quiet || ! git diff --staged --quiet || [ -n "$(git ls-files --others --exclude-standard)" ]; then
  echo "WARNING: You have uncommitted local changes."
  read -rp "Continue with pull anyway? (y/N) " confirm
  [[ "$confirm" =~ ^[Yy]$ ]] || exit 0
fi

git pull --ff-only origin main
git fetch --tags

echo ""
echo "Up to date with GitHub."
echo "Latest tag: $(git describe --tags --abbrev=0 2>/dev/null || echo 'none')"
