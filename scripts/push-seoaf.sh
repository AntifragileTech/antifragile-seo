#!/usr/bin/env bash
# push-seoaf — commit all changes and push antifragile-seo to GitHub
# Usage: push-seoaf "optional commit message"

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

# Verify this is the right repo
if ! git remote get-url origin 2>/dev/null | grep -q "antifragile-seo"; then
  echo "ERROR: Not in antifragile-seo repo. Run from within the repo or use the installed command."
  exit 1
fi

# Check for changes
if git diff --quiet && git diff --staged --quiet && [ -z "$(git ls-files --others --exclude-standard)" ]; then
  echo "No changes to push."
  exit 0
fi

# Commit message
MSG="${1:-"update seo guidelines"}"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
TAG="v${TIMESTAMP}"

# Stage all changes (excluding .gitignore'd files)
git add -A

# Commit
git commit -m "${MSG}" -m "Auto-tagged: ${TAG}"

# Create version tag for rollback
git tag "${TAG}" -m "${MSG}"

# Push branch + tags
git push origin main
git push origin "${TAG}"

echo ""
echo "Pushed to GitHub."
echo "Tag created: ${TAG}"
echo "To roll back: rollback-seoaf ${TAG}"
