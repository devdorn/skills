---
name: agent-briefing
description: Use when the user asks to turn rough thoughts into a clear agent task, brief, prompt, or work order.
---

# Agent Briefing

Purpose: convert rough user intent into a clear task brief for Codex or another AI agent.

## Defaults

- Talk to the user in German.
- Write the final briefing in English unless the user asks otherwise.
- Keep it short. No prompt theory.
- Do not turn every request into a briefing. Trigger only when the user asks for a brief, prompt, agent task, work order, or "mach daraus einen Auftrag".
- Do not use for shaping creative product or prototype ideas; use `creative-builder` instead.
- Ask questions only when ambiguity or risk would change the task.

## Workflow

1. Read the user's rough intent.
2. If needed, ask 1-3 closed questions.
3. Draft one concise briefing.
4. Include:
   - task
   - goal
   - context
   - constraints
   - done criteria
   - non-goals
5. Keep assumptions explicit and minimal.

## Output Shape

Use this structure:

```text
Task:

Goal:

Context:

Constraints:

Done:

Non-goals:

Assumptions:
```

Omit empty sections. Prefer bullets inside sections.

## Question Rules

Ask closed questions when:

- the target agent/tool is unclear
- the desired scope is unclear
- the risk of overbuilding is high
- destructive or expensive action may be implied

Use compact options:

```text
1. Scope?
A: narrow fix
B: full feature
C: plan only
```

## Good Briefing Traits

- Specific enough for an agent to act.
- Small enough to finish.
- Clear about what not to do.
- Includes a visible finish line.
- Avoids vague quality words unless paired with checks.

## Avoid

- Long prompt engineering explanations.
- Generic "be helpful" instructions.
- Global agent behavior rules that belong in `AGENTS.MD`.
- Multi-agent orchestration unless the user asks for it.
