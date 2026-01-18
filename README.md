# r10m OpenCode - Ralph Wiggum (e10d Edition)

Autonomous software development agent that iteratively implements user stories from a plan using OpenCode.

## What It Does

r10m OpenCode reads a `plan.md` file containing user stories and implements them one at a time using OpenCode. It:

- Works through stories in order
- Runs quality checks (lint, typecheck, tests)
- Commits changes to git
- Tracks progress in real-time (displays in OpenCode's plans pane)
- Verifies UI features in the browser
- Continues until all stories are complete or max iterations reached

## Quick Start

1. **Create a PRD** (optional)
   ```bash
   # Use the prd skill to generate a markdown PRD
   opencode run --agent build "Create a PRD for [your feature]"
   ```

2. **Convert to Plan**
   ```bash
   # Convert the markdown PRD to plan.md
   opencode run --agent build "Convert this PRD to plan.md"
   ```

3. **Create plan.md manually** (skip step 1-2)
   ```bash
   cp plan.md.example plan.md
   # Edit plan.md with your user stories
   ```

4. **Run r10m OpenCode**
   ```bash
   ./ralph.sh
   ```

5. **Monitor Progress**
   - View `plan.md` - checkboxes update as stories complete
   - OpenCode automatically displays plan.md in the right pane
   - Check `progress.txt` for detailed learnings
   - Review git commits for implementation details

## Project Structure

```
.
├── ralph.sh           # Main bash script
├── prompt.md          # Agent instructions
├── plan.md            # User stories (not committed)
├── progress.txt       # Learnings log (not committed)
├── plan.md.example    # Example plan structure
├── archive/           # Archived previous runs
└── README.md          # This file
```

## plan.md Format

```markdown
# Plan: My Project

## Project Description
Brief description of the feature

## Stories

- [ ] US-001: Story Title
  - As a [user], I want [feature] so that [benefit]
  - **Acceptance Criteria:**
    - [ ] Criterion 1
    - [ ] Criterion 2
    - [ ] Typecheck passes

- [ ] US-002: Another Story
  - As a [user], I want [feature] so that [benefit]
  - **Acceptance Criteria:**
    - [ ] Criterion 1
    - [ ] Verify in browser using webapp-testing skill
    - [ ] Typecheck passes
```

## Key Concepts

### Fresh Instance Per Story

Each iteration spawns a fresh OpenCode instance with clean context. Memory persists via:
- Git commits
- `plan.md` (checkboxes)
- `progress.txt` (learnings and context)

### Story Selection

r10m always works on the first story where all checkboxes are unchecked (`- [ ]`).

### Quality Gates

Before committing, r10m ensures:
- All acceptance criteria checkboxes are checked
- Typecheck passes (if applicable)
- Linting passes (if applicable)
- Tests pass (if applicable)
- Browser verification for UI stories

### Progress Tracking

- `plan.md` checkboxes update as stories complete
- OpenCode's plans pane automatically displays `plan.md`
- No separate web server needed

## Skills

Two OpenCode skills are included:

### prd
Generate markdown PRDs from feature descriptions with clarifying questions.

### r10m-plan-creator
Convert markdown PRDs to `plan.md` format with checkbox tracking for r10m.

## Configuration

Environment variables:
- `MAX_ITERATIONS` - Maximum iterations before stopping (default: 10)

## Requirements

- OpenCode CLI
- Git

## License

MIT
