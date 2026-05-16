# Skills

Skills and scripts for agents. My own and adapted ideas from the web, e.g. [steipete/agent-scripts](https://github.com/steipete/agent-scripts) and [mattpocock/skills](https://github.com/mattpocock/skills).

Skills are the main routing layer. Each `skills/<category>/<name>/SKILL.md` has YAML front matter:

```yaml
---
name: skill-name
description: "Use when ..."
---
```

## Structure

- `skills/productivity`: work modes, briefings, planning, stress tests
- `skills/creativity`: idea shaping, prototypes, creative build flows
- `skills/engineering`: coding, debugging, review, architecture

## Current Skills

- `agent-briefing`: turn rough thoughts into a clear agent task
- `api-feature`: build a .NET Minimal API endpoint from contract to tests
- `creative-builder`: shape a vague creative idea into a small first build
- `diagnose`: reproduce, debug, and fix software bugs with evidence
- `grill-me`: stress-test a plan or decision one question at a time
- `skill-auditor`: audit skills for trigger clarity, overlap, and fit
- `skill-builder`: create and refine skills without prompt-theory drift

## Agent Files

- `AGENTS.MD`: shared source of truth for agent behavior in this repo
- `CLAUDE.md`: thin pointer to `AGENTS.MD`

## Templates

- `templates/dotnet10`: starter `AGENTS.MD` and `CLAUDE.md` for .NET 10 software projects

## Usage

See [docs/usage.md](docs/usage.md).

## Mobile

Short iPad-friendly prompts live in [snippets/mobile](snippets/mobile).

## Local Setup

Link skills into local agent folders:

```bash
scripts/link-skills.sh --all
```

On Windows 11 / PowerShell:

```powershell
.\scripts\link-skills.ps1 -All
```

Check setup:

```bash
scripts/doctor.sh
```

```powershell
.\scripts\doctor.ps1
```
