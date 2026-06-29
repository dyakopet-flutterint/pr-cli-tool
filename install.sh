#!/usr/bin/env bash
# install.sh — installs pr-open from GitHub releases
# Usage (remote): curl -fsSL https://github.com/OWNER/REPO/releases/latest/download/install.sh | bash
# Usage (local):  ./install.sh

set -euo pipefail

GITHUB_REPO="dyakopet-flutterint/pr-cli-tool"   # ← update if you fork
INSTALL_DIR="/usr/local/bin"
RED='\033[0;31m'; GREEN='\033[0;32m'; RESET='\033[0m'

die() { echo -e "${RED}error:${RESET} $*" >&2; exit 1; }

# ── detect if running locally (files exist next to this script) ───────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-install.sh}")" 2>/dev/null && pwd || echo "")"

if [[ -f "$SCRIPT_DIR/pr-open" ]]; then
  echo "Installing from local files..."
  SOURCE_DIR="$SCRIPT_DIR"
else
  echo "Downloading latest release from github.com/$GITHUB_REPO ..."
  command -v curl >/dev/null 2>&1 || die "curl is required"
  TMPDIR=$(mktemp -d)
  trap "rm -rf $TMPDIR" EXIT

  BASE_URL="https://github.com/$GITHUB_REPO/releases/latest/download"
  curl -fsSL "$BASE_URL/pr-open"        -o "$TMPDIR/pr-open"
  curl -fsSL "$BASE_URL/default-desc.md" -o "$TMPDIR/default-desc.md"
  SOURCE_DIR="$TMPDIR"
fi

# ── install ───────────────────────────────────────────────────────────────────
[[ -w "$INSTALL_DIR" ]] || die "$INSTALL_DIR is not writable. Try: sudo bash install.sh"

cp "$SOURCE_DIR/pr-open"         "$INSTALL_DIR/pr-open"
cp "$SOURCE_DIR/default-desc.md" "$INSTALL_DIR/default-desc.md"
chmod +x "$INSTALL_DIR/pr-open"

echo -e "${GREEN}✓${RESET} Installed to $INSTALL_DIR/pr-open  ($(pr-open --version))"

# ── detect shell rc ───────────────────────────────────────────────────────────
if [[ "${SHELL:-}" == */zsh ]]; then  RC="$HOME/.zshrc"
elif [[ "${SHELL:-}" == */bash ]]; then RC="$HOME/.bashrc"
else RC="$HOME/.profile"; fi

ALIAS_LINE="alias pr-open='pr-open'"
if ! grep -qF "$ALIAS_LINE" "$RC" 2>/dev/null; then
  printf '\n# pr-open (added by install.sh)\n%s\n' "$ALIAS_LINE" >> "$RC"
  echo -e "${GREEN}✓${RESET} Alias added to $RC"
fi

echo ""
echo "Run: pr-open"
echo "(If not found yet: source $RC)"
