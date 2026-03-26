#!/bin/bash
# PM-OS Compact Context Re-Injector

WORKSPACE="$(cd "$(dirname "$0")/../.." && pwd)"
TODAY=$(date +'%Y-%m-%d (%a %b %d)')
CONFIG="$WORKSPACE/project-config.md"

echo "=== PM-OS Post-Compact Context Recovery — $TODAY ==="
echo ""

if [ -f "$CONFIG" ]; then
  PRODUCT=$(awk -F': ' '/^product_names:/{print $2}' "$CONFIG")
  echo "Project: $PRODUCT"
  echo ""
  echo "Priorities:"
  awk '/^priorities:/{found=1; next} found && /^  - /{print " " $0; next} found{exit}' "$CONFIG"
  echo ""
  echo "Key stakeholders:"
  awk '/^stakeholders:/{found=1; next} found && /^  - /{gsub(/^  - /,"  "); print; next} found{exit}' "$CONFIG"
  echo ""
fi

echo "Output rule: All new files → outputs/. Read project-config.md for output format preferences."
echo "==="
