# Usage

This repo is the source of truth for personal agent skills, shared agent rules, and small adapters for different AI tools.

## Mental Model

- `AGENTS.MD`: global repo behavior and collaboration rules
- `skills/`: reusable work modes
- project `AGENTS.MD`: local truth for a specific codebase
- `templates/`: reusable starter files for new projects
- adapters/snippets: thin translations for tools that do not understand Codex skills

Skills are modes. `AGENTS.MD` is environment. Project rules are local truth.

## Codex

Codex skills are not automatically active just because they exist in a random repo.

Use this repo to:

- design skills
- review skill quality
- keep a shareable source of truth
- copy/install useful skills into the Codex skills location when ready

In normal projects:

- keep project-specific rules in that project's `AGENTS.MD`
- reference or copy only the skills that are actually useful there
- avoid dumping the whole skill library into every workroot

For low-maintenance local setup, link this repo's skills into Codex:

```bash
scripts/link-skills.sh --codex
```

On Windows 11 / PowerShell:

```powershell
.\scripts\link-skills.ps1 -Codex
```

This keeps the repo as source of truth and exposes the skills through `~/.codex/skills`.

## Claude

If Claude supports local skills/context folders on your setup, link the same source skills:

```bash
scripts/link-skills.sh --claude
```

On Windows 11 / PowerShell:

```powershell
.\scripts\link-skills.ps1 -Claude
```

This creates links under `~/.claude/skills` without duplicating files.

## Other Agents

Most agents do not understand Codex `SKILL.md` files directly.

Use thin adapters:

- `CLAUDE.md`: point Claude Code to `AGENTS.MD`
- Cursor rules: translate only the needed project rules
- Copilot instructions: keep them short and project-specific
- ChatGPT project instructions: use concise global behavior plus selected modes

Do not duplicate everything. Keep one source of truth where possible.

## Mobile

Mobile apps usually cannot read local repo files automatically.

Use short snippets instead of full skills. This repo includes mobile snippets in `snippets/mobile`.

```text
Use my agent-briefing mode.
Ask closed questions only when needed.
Turn my rough thought into a clear task brief.
Keep it short.
```

Good mobile snippets:

- `agent-briefing.txt`
- `creative-builder.txt`
- `grill-me.txt`
- `api-feature.txt`
- `diagnose.txt`

If the Codex app is connected to this Mac/workspace, use the repo directly when you want file changes. For loose iPad brainstorming, start with a mobile snippet, then hand the refined brief back to Codex for implementation.

## Suggested Structure

```text
skills/
  productivity/
  creativity/
  engineering/

docs/
  usage.md

scripts/
  link-skills.sh
  link-skills.ps1
  doctor.sh
  doctor.ps1

adapters/
  claude/
  cursor/
  chatgpt/
  copilot/

snippets/
  mobile/
  quick-prompts/

examples/
  agent-briefs/
  creative-builds/

templates/
  dotnet10/
```

Create folders only when there is real content.

## Growth Rule

Add one useful thing at a time.

Before adding a file, ask:

- Does this apply globally? Put it in `AGENTS.MD`.
- Is this a repeatable mode? Make a skill.
- Is this for one project? Put it in the project.
- Is this for a tool that cannot read skills? Make a thin adapter/snippet.

Avoid broad frameworks. Prefer small working pieces.

## Setup Check

Run doctor after cloning or changing links:

```bash
scripts/doctor.sh
```

On Windows 11 / PowerShell:

```powershell
.\scripts\doctor.ps1
```

## Templates

Templates are starter files for a project workroot.

Example: `templates/dotnet10` contains an `AGENTS.MD` and `CLAUDE.md` for .NET 10 API projects.

Manual use:

```bash
cp templates/dotnet10/AGENTS.MD /path/to/project/AGENTS.MD
cp templates/dotnet10/CLAUDE.md /path/to/project/CLAUDE.md
```

A future `apply-template` script would only automate this copy step and protect existing files.
