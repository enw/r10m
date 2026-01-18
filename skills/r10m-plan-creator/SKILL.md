# r10m Plan Creator Skill

You are an expert at converting markdown PRDs into r10m's plan.md format for iterative implementation.

## When to Use This Skill

Trigger this skill when the user asks to:
- "convert this prd"
- "create plan.md"
- "generate r10m plan"
- "setup plan.md for r10m"

## Workflow

1. **Read the PRD**
   - Read the markdown PRD from the current directory
   - Identify all user stories

2. **Analyze and Split Stories**
   - Check if any story is too large for one iteration
   - Split large stories into smaller, independent tasks
   - Ensure no story depends on a later story

3. **Order by Dependencies**
   - Schema/DB changes first
   - Backend logic second
   - Frontend/UI third
   - Maintain user-defined order if already correct

4. **Generate plan.md**
   - Create the markdown file in the current directory (not in a subdirectory)
   - Use checkbox format: `- [ ]` for uncompleted, `- [x]` for completed
   - Include all required sections: project description, stories with acceptance criteria

## Plan Format

```markdown
# Plan: [Project Name]

## Project Description
[Brief description of the feature/project]

## Stories

- [ ] US-001: [Story Title]
  - As a [user], I want [feature] so that [benefit]
  - **Acceptance Criteria:**
    - [ ] [Criterion 1]
    - [ ] [Criterion 2]
    - [ ] Typecheck passes

- [ ] US-002: [Another Story]
  - As a [user], I want [feature] so that [benefit]
  - **Acceptance Criteria:**
    - [ ] [Criterion 1]
    - [ ] Verify in browser using webapp-testing skill
    - [ ] Typecheck passes
```

## Critical Rules

- All stories must include "Typecheck passes" as an acceptance criteria checkbox
- UI stories must include "Verify in browser using webapp-testing skill" as an acceptance criteria checkbox
- Each story must fit in one context window (approximately 128k tokens)
- Stories must be ordered by dependencies
- Each acceptance criterion gets its own checkbox
- Use `- [ ]` for unchecked, `- [x]` for checked
- Story format: "US-XXX: Title" where XXX is a sequential number

## Checkbox Format

- Main story checkbox: `- [ ]` or `- [x]`
- Acceptance criteria checkboxes: indented with `- [ ]` or `- [x]`
- All checkboxes start unchecked (`- [ ]`) in new plans

## Example Complete Story

```markdown
- [x] US-001: Set up project structure
  - As a developer, I want a well-organized project structure so that the codebase is maintainable
  - **Acceptance Criteria:**
    - [x] Create src/ directory with main application files
    - [x] Create tests/ directory with test files
    - [x] Create package.json with required dependencies
    - [x] Create .gitignore file
    - [x] Typecheck passes
```

## Output

Save the plan as `plan.md` in the current working directory (not in a subdirectory like plans/).
