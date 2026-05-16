#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ok=1

check_file() {
  local path="$1"
  if [[ -f "$path" ]]; then
    echo "ok: $path"
  else
    echo "missing: $path" >&2
    ok=0
  fi
}

check_dir() {
  local path="$1"
  if [[ -d "$path" ]]; then
    echo "ok: $path"
  else
    echo "missing: $path" >&2
    ok=0
  fi
}

cd "$repo_root"

check_file "AGENTS.MD"
check_file "CLAUDE.md"
check_file "README.md"
check_file "docs/usage.md"
check_file "scripts/link-skills.sh"
check_file "scripts/link-skills.ps1"
check_file "scripts/doctor.sh"
check_file "scripts/doctor.ps1"
check_dir "skills"
check_dir "templates/dotnet10"
check_dir "snippets/mobile"

while IFS= read -r skill_file; do
  if grep -q '^name:' "$skill_file" && grep -q '^description:' "$skill_file"; then
    echo "ok: $skill_file"
  else
    echo "bad frontmatter: $skill_file" >&2
    ok=0
  fi
done < <(find skills -mindepth 3 -maxdepth 3 -type f -name SKILL.md | sort)

for target in "$HOME/.codex/skills" "$HOME/.claude/skills"; do
  if [[ ! -d "$target" ]]; then
    echo "missing target: $target" >&2
    ok=0
    continue
  fi

  while IFS= read -r skill_file; do
    skill_dir="${skill_file%/SKILL.md}"
    skill_name="$(basename "$skill_dir")"
    link_path="$target/$skill_name"
    if [[ -L "$link_path" && -e "$link_path/SKILL.md" ]]; then
      echo "ok: $link_path"
    else
      echo "missing/bad link: $link_path" >&2
      ok=0
    fi
  done < <(find skills -mindepth 3 -maxdepth 3 -type f -name SKILL.md | sort)
done

if [[ $ok -eq 1 ]]; then
  echo "doctor: ok"
else
  echo "doctor: issues found" >&2
  exit 1
fi
