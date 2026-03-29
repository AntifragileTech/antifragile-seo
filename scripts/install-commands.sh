#!/usr/bin/env bash
# install-commands.sh — install push-seoaf, pull-seoaf, rollback-seoaf system-wide
# Usage: ./scripts/install-commands.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INSTALL_DIR="/usr/local/bin"

# Determine install dir (fall back to ~/bin if no sudo)
if [ ! -w "$INSTALL_DIR" ]; then
  INSTALL_DIR="$HOME/bin"
  mkdir -p "$INSTALL_DIR"
  echo "Note: Installing to $INSTALL_DIR (add to PATH if not already there)"
fi

SCRIPTS=(
  "push-seoaf:push-seoaf.sh"
  "pull-seoaf:pull-seoaf.sh"
  "rollback-seoaf:rollback-seoaf.sh"
)

for entry in "${SCRIPTS[@]}"; do
  CMD="${entry%%:*}"
  FILE="${entry##*:}"
  SRC="${REPO_DIR}/scripts/${FILE}"

  chmod +x "$SRC"

  # Create a wrapper that always calls the script from this repo
  cat > "${INSTALL_DIR}/${CMD}" <<EOF
#!/usr/bin/env bash
exec "${SRC}" "\$@"
EOF
  chmod +x "${INSTALL_DIR}/${CMD}"
  echo "Installed: ${INSTALL_DIR}/${CMD}"
done

echo ""
echo "Commands installed:"
echo "  push-seoaf     — commit and push changes to GitHub"
echo "  pull-seoaf     — pull latest from GitHub"
echo "  rollback-seoaf — roll back to a previous version"
echo ""
echo "Usage:"
echo "  push-seoaf \"added new GEO tactics\""
echo "  pull-seoaf"
echo "  rollback-seoaf              # list versions"
echo "  rollback-seoaf v20240315    # roll back to tag"
