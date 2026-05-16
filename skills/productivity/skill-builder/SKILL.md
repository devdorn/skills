---
name: skill-builder
description: Use when the user wants to create or update Codex skill files in this repo.
---

# Skill Builder

Purpose: help the user create practical Codex skills without getting lost in prompt tips, internet advice, or over-designed frameworks.

## Defaults

- Talk to the user in German.
- Write skill artifacts in English unless the user asks otherwise.
- Use caveman style: terse, direct, noun phrases ok.
- Start with closed questions before writing.
- Prefer one small useful skill over a broad system.
- Keep `SKILL.md` lean. No extra docs unless needed.
- Use web research only when the user asks for examples, freshness, or external comparison.

## Workflow

1. Clarify scope with 3-5 closed questions.
2. Propose:
   - skill name
   - folder path
   - trigger description
   - expected behavior
3. Create or update files.
4. Validate:
   - frontmatter has `name` and `description`
   - description clearly says when to use the skill
   - body contains only operational guidance
   - no README, changelog, or process notes inside the skill folder
5. Summarize changed files and next suggested skill.

## Question Pattern

Ask compact questions like:

```text
1. Scope?
A: create new skills
B: improve existing skills
C: review skill quality

2. Language?
A: German
B: English
C: German dialogue, English files
```

Use 2-3 options per question. Recommend one option only when helpful.

## Skill Shape

Default folder:

```text
skills/<category>/<skill-name>/SKILL.md
```

Default categories:

- `productivity`: work modes, briefings, planning, stress tests
- `engineering`: coding, debugging, review, architecture
- `creativity`: ideation, writing, visual/building workflows

## Writing Rules

- Frontmatter:
  - `name`: lowercase kebab-case
  - `description`: one clear trigger sentence, including when to use it
- Body:
  - short purpose
  - defaults
  - workflow
  - validation/checklist if useful
- Avoid:
  - generic prompting advice
  - long philosophy
  - copied internet tips
  - multiple overlapping skills at once

## Suggested Next Skills

When asked for ideas, suggest from the user's work:

- `agent-briefing`: turn messy intent into concise agent instructions
- `code-review-caveman`: terse bug-focused code review style
- `creative-builder`: shape vague creative ideas into buildable first versions
- `oss-skill-review`: check skills for shareability and clean triggers
- `daily-dev-flow`: convert daily work into small agent-ready tasks
