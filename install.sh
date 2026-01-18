#!/bin/bash

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

# Check opencode config directory
OPENCODE_SKILL_DIR="$HOME/.config/opencode/skill"

if [ ! -d "$OPENCODE_SKILL_DIR" ]; then
    log_warn "Creating opencode skill directory..."
    mkdir -p "$OPENCODE_SKILL_DIR"
fi

# Copy skills to opencode config directory
log_info "Installing r10m skills to opencode..."

# Copy prd skill
if [ -d "skills/prd" ]; then
    rm -rf "$OPENCODE_SKILL_DIR/prd"
    cp -r skills/prd "$OPENCODE_SKILL_DIR/"
    log_info "Installed prd skill"
fi

# Copy r10m-plan-creator skill
if [ -d "skills/r10m-plan-creator" ]; then
    rm -rf "$OPENCODE_SKILL_DIR/r10m-plan-creator"
    cp -r skills/r10m-plan-creator "$OPENCODE_SKILL_DIR/"
    log_info "Installed r10m-plan-creator skill"
fi

# Make ralph.sh executable
chmod +x ralph.sh
log_info "Made ralph.sh executable"

echo ""
log_info "r10m installation complete!"
echo ""
echo "Usage:"
echo "  1. Create a plan.md or use the prd skill: opencode run --agent build 'Create a PRD for [feature]'"
echo "  2. Convert PRD to plan: opencode run --agent build 'Convert this PRD to plan.md'"
echo "  3. Run r10m: ./ralph.sh"
