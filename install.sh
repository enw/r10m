#!/bin/bash

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_cmd() {
    echo -e "${BLUE}[CMD]${NC} $1"
}

# Check opencode config directory
OPENCODE_SKILL_DIR="$HOME/.config/opencode/skill"
R10M_DIR="$HOME/.local/share/r10m"

if [ ! -d "$OPENCODE_SKILL_DIR" ]; then
    log_warn "Creating opencode skill directory..."
    mkdir -p "$OPENCODE_SKILL_DIR"
fi

# Create r10m share directory for template files
if [ ! -d "$R10M_DIR" ]; then
    mkdir -p "$R10M_DIR"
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

# Install r10m CLI
log_info "Installing r10m CLI..."

# Create ~/.local/bin if it doesn't exist
mkdir -p "$HOME/.local/bin/"

# Copy r10m binary
cp r10m "$HOME/.local/bin/r10m"
chmod +x "$HOME/.local/bin/r10m"
log_info "Installed r10m to ~/.local/bin/r10m"

# Create riom alias (symlink)
ln -sf "$HOME/.local/bin/r10m" "$HOME/.local/bin/riom"
log_info "Created riom alias in ~/.local/bin/riom"

# Copy plan.md.example to share directory for r10m init
if [ -f "plan.md.example" ]; then
    cp plan.md.example "$R10M_DIR/"
    log_info "Installed plan.md.example to ~/.local/share/r10m/"
fi

# Add ~/.local/bin to PATH if not present
add_to_path() {
    local shell_config=""

    # Detect shell
    if [[ "$SHELL" == *"zsh"* ]]; then
        shell_config="$HOME/.zshrc"
    else
        shell_config="$HOME/.bashrc"
    fi

    # Check if PATH already contains ~/.local/bin
    if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
        log_warn "Adding ~/.local/bin to PATH in $shell_config"
        echo "" >> "$shell_config"
        echo "# Added by r10m installer" >> "$shell_config"
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$shell_config"
        log_info "PATH updated in $shell_config"
        log_warn "Run: source $shell_config or restart your shell"
    else
        log_info "~/.local/bin already in PATH"
    fi
}

add_to_path

echo ""
log_info "r10m installation complete!"
echo ""
echo "CLI Commands:"
echo "  r10m init          Initialize a new project with plan.md"
echo "  r10m run [n]       Run r10m (default: 10 iterations)"
echo "  r10m status        Show current progress"
echo "  r10m create-prd    Generate a PRD"
echo "  r10m convert-prd   Convert PRD to plan.md"
echo ""
echo "Alias:"
echo "  riom is identical to r10m"
echo ""
echo "Quick Start:"
echo "  cd /path/to/your/project"
echo "  r10m init                 # Create plan.md"
echo "  # Edit plan.md with your stories"
echo "  r10m run                   # Start implementation"
echo ""
