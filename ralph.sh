#!/bin/bash

set -e

# Configuration
MAX_ITERATIONS=${MAX_ITERATIONS:-10}
PLAN_FILE="plan.md"
PROGRESS_FILE="progress.txt"
ARCHIVE_DIR="archive"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check required files
check_prerequisites() {
    if [ ! -f "$PLAN_FILE" ]; then
        log_error "plan.md not found. Please create it first using the plan-creator skill."
        exit 1
    fi
}

# Archive previous run
archive_if_needed() {
    if [ -f "$PROGRESS_FILE" ] && [ -f "$PLAN_FILE" ]; then
        # Check if plan has been modified or if we're on a different branch
        last_modified=$(stat -f %m "$PLAN_FILE" 2>/dev/null || stat -c %Y "$PLAN_FILE" 2>/dev/null)
        progress_modified=$(stat -f %m "$PROGRESS_FILE" 2>/dev/null || stat -c %Y "$PROGRESS_FILE" 2>/dev/null)

        current_branch=$(git branch --show-current 2>/dev/null || echo "unknown")

        # Archive if progress is older than plan or if branch changed (detected via git)
        if [ "$progress_modified" -lt "$last_modified" ]; then
            log_warn "Plan file modified since last run. Archiving previous progress..."
            archive_dir="$ARCHIVE_DIR/$(date +%Y-%m-%d)-${current_branch}"
            mkdir -p "$archive_dir"
            cp "$PLAN_FILE" "$archive_dir/"
            cp "$PROGRESS_FILE" "$archive_dir/"
            rm "$PROGRESS_FILE"
            log_info "Archived to $archive_dir"
        fi
    fi
}

# Initialize progress file
init_progress() {
    if [ ! -f "$PROGRESS_FILE" ]; then
        cat > "$PROGRESS_FILE" << 'EOF'
# Progress Log

This file tracks learnings and context across iterations.

---
EOF
    fi
}

# Run one iteration
run_iteration() {
    local iteration=$1
    log_info "Starting iteration $iteration/$MAX_ITERATIONS"

    # Run opencode with the build agent
    cat prompt.md | opencode run --agent build --title "r10m iteration $iteration" --format json 2>&1 | tee /tmp/ralph-output.log || true

    # Check for completion signal
    if grep -q "<promise>COMPLETE</promise>" /tmp/ralph-output.log; then
        log_info "All stories completed!"
        return 0
    fi

    # Check for failure
    if grep -q "<promise>FAILED</promise>" /tmp/ralph-output.log; then
        log_error "Iteration failed. Check progress.txt for details."
        return 1
    fi

    sleep 2
    return 2
}

# Main loop
main() {
    log_info "r10m starting..."
    check_prerequisites
    archive_if_needed
    init_progress

    for i in $(seq 1 $MAX_ITERATIONS); do
        run_iteration $i
        result=$?

        if [ $result -eq 0 ]; then
            log_info "Success! All stories implemented."
            break
        elif [ $result -eq 1 ]; then
            log_error "Failed after $i iterations."
            exit 1
        fi
    done
}

main
