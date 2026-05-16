---
name: skill-auditor
description: Use when the user wants to audit, review, or test existing skills in this repo before deciding on changes.
---

# Skill Auditor

Purpose: keep the skill library small, sharp, and useful.

## Defaults

- Audit skills critically but constructively.
- Read relevant `skills/**/SKILL.md` files first.
- Include `README.md` and `docs/usage.md` when repo structure or usage is part of the question.
- Suggest patches, but do not edit unless the user asks.
- Prefer small fixes over broad rewrites.

## Workflow

1. Identify audit scope.
2. Read target skills and relevant docs.
3. Check each skill for:
   - trigger clarity
   - scope size
   - overlap with other skills
   - operational usefulness
   - fit as skill vs `AGENTS.MD` vs template vs snippet
4. Generate trigger and non-trigger examples.
5. Report findings by impact.
6. Suggest the smallest useful patch.

## Checks

### Trigger

- Is the `description` specific enough to route correctly?
- Does it say when to use the skill?
- Is it too broad or too narrow?
- Could another skill steal the same request?

### Body

- Does the body tell the agent what to do?
- Is it short enough to stay useful?
- Does it avoid generic prompt theory?
- Does it avoid rules that belong in `AGENTS.MD`?

### Fit

Use this classification:

- Global default: `AGENTS.MD`
- Repeatable work mode: skill
- Project starter: template
- Mobile/tool prompt: snippet
- Detailed reference: `references/` inside a skill only when needed

## Self-Test

For each audited skill, produce:

```text
Should trigger:
- ...
- ...

Should not trigger:
- ...
- ...
```

Keep examples realistic and close to the user's work.

## Output Shape

```text
Findings:

Overlap:

Trigger tests:

Suggested patches:

Next action:
```

Order findings by impact. Keep it concise.

## Avoid

- Grading for style only.
- Expanding every skill.
- Creating new skills during audit unless the user asks.
- Treating copied internet patterns as automatically good.
