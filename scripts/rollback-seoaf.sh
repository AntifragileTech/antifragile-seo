#!/usr/bin/env bash
# rollback-seoaf — roll back antifragile-seo to a previous tagged version
# Usage:
#   rollback-seoaf            → list available versions
#   rollback-seoaf v20240315  → roll back to that tag

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

# Verify this is the right repo
if ! git remote get-url origin 2>/dev/null | grep -q "antifragile-seo"; then
  echo "ERROR: Not in antifragile-seo repo."
  exit 1
fi

# Fetch latest tags
git fetch --tags --quiet

# No argument → list versions
if [ -z "${1:-}" ]; then
  echo "Available versions (newest first):"
  echo ""
  git tag --sort=-version:refname | head -30 | while read -r tag; do
    date_str=$(git log -1 --format="%ci" "$tag" 2>/dev/null | cut -c1-16)
    msg=$(git tag -l --format="%(contents:subject)" "$tag" 2>/dev/null | head -1)
    printf "  %-20s  %s  %s\n" "$tag" "$date_str" "$msg"
  done
  echo ""
  echo "Usage: rollback-seoaf <tag>"
  exit 0
fi

TARGET_TAG="$1"

# Validate tag exists
if ! git rev-parse "$TARGET_TAG" >/dev/null 2>&1; then
  echo "ERROR: Tag '$TARGET_TAG' not found."
  echo "Run 'rollback-seoaf' with no arguments to list available versions."
  exit 1
fi

CURRENT=$(git describe --tags --abbrev=0 2>/dev/null || echo "unknown")
echo "Current version : ${CURRENT}"
echo "Rolling back to : ${TARGET_TAG}"
echo ""
read -rp "This will create a new commit restoring that version. Continue? (y/N) " confirm
[[ "$confirm" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 0; }

# Check out the target tag's tree into a temp branch, then bring it to main via commit
ROLLBACK_BRANCH="rollback-temp-$$"
git checkout -b "$ROLLBACK_BRANCH" "$TARGET_TAG" --quiet

# Go back to main, reset its tree to the rollback state (without rewriting history)
git checkout main --quiet
git checkout "$ROLLBACK_BRANCH" -- . 2>/dev/null || true
git branch -D "$ROLLBACK_BRANCH" --quiet

# Commit the rollback
ROLLBACK_TIMESTAMP=$(date +%Y%m%d-%H%M%S)
ROLLBACK_TAG="v${ROLLBACK_TIMESTAMP}"
git add -A
git commit -m "rollback: restore to ${TARGET_TAG}" -m "Rolled back from ${CURRENT} → ${TARGET_TAG}"
git tag "${ROLLBACK_TAG}" -m "rollback to ${TARGET_TAG}"

# Push
git push origin main
git push origin "${ROLLBACK_TAG}"

echo ""
echo "Rollback complete. Restored to ${TARGET_TAG}."
echo "Rollback commit tagged: ${ROLLBACK_TAG}"
