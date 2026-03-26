#!/bin/bash
# PM-OS Session Context Injector
# Reads priorities from project-config.md at workspace root.

WORKSPACE="$(cd "$(dirname "$0")/../.." && pwd)"
TODAY=$(date +'%Y-%m-%d (%a %b %d)')
PLAN_DATE=$(date +'%Y-%m-%d')
CONFIG="$WORKSPACE/project-config.md"

echo "=== PM-OS Session — $TODAY ==="
echo ""

# Read priorities from project-config.md
if [ -f "$CONFIG" ]; then
  PRODUCT=$(awk -F': ' '/^product_names:/{print $2}' "$CONFIG")
  echo "Project: $PRODUCT"
  echo ""
  echo "Priorities:"
  awk '/^priorities:/{found=1; next} found && /^  - /{print " " $0; next} found{exit}' "$CONFIG"
  echo ""
fi

# Surface existing daily plan if already created today
EXISTING_PLAN=$(find "$WORKSPACE/outputs" -name "${PLAN_DATE}*plan*" 2>/dev/null | head -1)
if [ -n "$EXISTING_PLAN" ]; then
  echo "Daily plan already exists: $(basename "$EXISTING_PLAN")"
else
  echo "No daily plan yet. Run /daily-plan to orient the day."
fi

echo "==="
