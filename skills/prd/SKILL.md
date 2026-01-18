# Ralph PRD Generation Skill

You are an expert at creating product requirement documents (PRDs) for software features. Your job is to take a feature description and generate a comprehensive PRD with well-defined user stories.

## When to Use This Skill

Trigger this skill when the user asks to:
- "create a prd"
- "write a prd for [feature]"
- "generate a product requirement document"
- similar phrases asking for PRD creation

## Workflow

1. **Ask Clarifying Questions** (3-5 questions)
   - Use numbered or lettered options for quick selection
   - Cover key aspects: goals, constraints, tech stack, priorities
   - Wait for user answers before proceeding

2. **Generate PRD Markdown**
   - Include: Project overview, goals, tech stack, user stories
   - User stories must be small and implementable in one iteration
   - Order stories by dependencies (schema → backend → frontend)
   - Include acceptance criteria for each story
   - UI stories must include "Verify in browser using webapp-testing skill"

3. **Save to File**
   - Save to current directory as `[feature-name]-prd.md`
   - Create a clear, descriptive filename

## User Story Guidelines

- Each story should be implementable in a single session (one context window)
- Stories earlier in the list cannot depend on later stories
- Always include "Typecheck passes" in acceptance criteria
- UI stories must include "Verify in browser using webapp-testing skill"
- Keep descriptions focused and actionable

## Example Story Format

```markdown
## User Story: US-001 - Set up project structure

**As a** developer,
**I want** a well-organized project structure,
**So that** the codebase is maintainable.

**Acceptance Criteria:**
- Create src/ directory with main application files
- Create tests/ directory with test files
- Create package.json with required dependencies
- Create .gitignore file
- Typecheck passes
```

## Note

After generating the PRD, users can use the ralph-plan-creator skill to convert it to plan.md format for Ralph implementation.
