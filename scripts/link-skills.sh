#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="$repo_root/skills"

targets=()

usage() {
  cat <<'EOF'
Usage: scripts/link-skills.sh [--codex] [--claude] [--all] [--dry-run]

Links every skill in this repo into agent skill folders.

Defaults:
  --all

Targets:
  --codex   ~/.codex/skills
  --claude  ~/.claude/skills

Safety:
  Existing matching symlinks are updated.
  Existing real files/directories are left untouched.
EOF
}

dry_run=0

if [[ $# -eq 0 ]]; then
  targets+=("$HOME/.codex/skills" "$HOME/.claude/skills")
fi

while [[ $# -gt 0 ]]; do
  case "$1" in
    --codex)
      targets+=("$HOME/.codex/skills")
      ;;
    --claude)
      targets+=("$HOME/.claude/skills")
      ;;
    --all)
      targets+=("$HOME/.codex/skills" "$HOME/.claude/skills")
      ;;
    --dry-run)
      dry_run=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

if [[ ! -d "$source_dir" ]]; then
  echo "Missing skills directory: $source_dir" >&2
  exit 1
fi

skill_dirs=()
while IFS= read -r skill_dir; do
  skill_dirs+=("$skill_dir")
done < <(find "$source_dir" -mindepth 3 -maxdepth 3 -type f -name SKILL.md -print | sed 's#/SKILL.md$##' | sort)

if [[ ${#skill_dirs[@]} -eq 0 ]]; then
  echo "No skills found in $source_dir" >&2
  exit 1
fi

for target in "${targets[@]}"; do
  if [[ $dry_run -eq 1 ]]; then
    echo "Would ensure target: $target"
  else
    mkdir -p "$target"
  fi

  for skill_dir in "${skill_dirs[@]}"; do
    skill_name="$(basename "$skill_dir")"
    link_path="$target/$skill_name"

    if [[ -L "$link_path" ]]; then
      if [[ $dry_run -eq 1 ]]; then
        echo "Would update symlink: $link_path -> $skill_dir"
      else
        ln -sfn "$skill_dir" "$link_path"
        echo "linked: $link_path -> $skill_dir"
      fi
      continue
    fi

    if [[ -e "$link_path" ]]; then
      echo "skip existing non-symlink: $link_path" >&2
      continue
    fi

    if [[ $dry_run -eq 1 ]]; then
      echo "Would link: $link_path -> $skill_dir"
    else
      ln -s "$skill_dir" "$link_path"
      echo "linked: $link_path -> $skill_dir"
    fi
  done
done
