---
name: creating-skills
description: Expert system for creating high-quality, predictable, and efficient ".agent/skills/" directories based on user requirements. Use when the user asks to create a new "skill" or "agent capability".
---

# Creating Skills

## When to use this skill
- When the user asks to "create a skill" for a specific task.
- When you need to automate a recurring pattern of work into a reusable agent instruction set.
- When defining new specialized behaviors for the Antigravity agent.

## Workflow
- [ ] **Define Name**: Select a gerund-form name (e.g., `managing-databases`).
- [ ] **Create Directory**: Initialize `.agent/skills/<skill-name>/`.
- [ ] **Write SKILL.md**: Draft the primary logic with YAML frontmatter.
- [ ] **Add Helpers**: (Optional) Populate `scripts/`, `examples/`, or `resources/`.
- [ ] **Validate**: Check that paths use `/` and logic is concise.

## Instructions

### 1. Structural Standards
Everything must reside in `.agent/skills/<skill-name>/`:
- `SKILL.md`: Root instruction file.
- `scripts/`: Helper scripts (prefer bash/npm scripts).
- `examples/`: Reference implementations.
- `resources/`: Templates or static assets.

### 2. YAML Frontmatter logic
- **name**: Lowercase-gerund-with-hyphens (e.g., `building-uis`). No "claude" or "anthropic".
- **description**: Third-person summary. Must include triggers.

### 3. Writing Principles
- **Conciseness**: Assume agent intelligence; avoid elementary explanations.
- **Progressive Disclosure**: Keep files <500 lines. Link to sub-documents for advanced detail.
- **Pathing**: Always use forward slashes `/`.
- **Degrees of Freedom**: 
    - Bullet points for heuristics.
    - Code blocks for templates.
    - Specific shell commands for fragile logic.

### 4. Logic Patterns
- **Validation**: Always "Plan-Validate-Execute". Check before changing.
- **Error Handling**: Use "Black Box" script execution instructions (e.g., "Run `--help` if unsure").

## Resources
- [Skill Creator Protocol](file:///d:/Skill%20Master/antigravity-skill-creator.md)
