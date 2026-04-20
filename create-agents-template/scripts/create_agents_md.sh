#!/usr/bin/env bash
set -euo pipefail

function resolve_script_dir() {
  local source="${BASH_SOURCE[0]}"
  while [ -h "$source" ]; do
    local dir
    dir="$(cd -P "$(dirname "$source")" && pwd)"
    source="$(readlink "$source")"
    [[ "$source" != /* ]] && source="$dir/$source"
  done
  cd -P "$(dirname "$source")/.." && pwd
}

function main() {
  local skill_dir template target_dir target
  skill_dir="$(resolve_script_dir)"
  template="$skill_dir/assets/AGENTS.template.md"
  target_dir="${1:-$(pwd)}"
  target="$target_dir/AGENTS.md"

  if [ ! -f "$template" ]; then
    echo "Template not found: $template" >&2
    exit 1
  fi

  cp "$template" "$target"
  echo "Created $target from template $template"
}

main "$@"
