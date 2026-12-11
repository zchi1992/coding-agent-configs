#!/usr/bin/env bash
set -euo pipefail

CONFIG_REPOSITORY="${CONFIG_REPOSITORY:-https://github.com/zchi1992/coding-agent-configs.git}"
CONFIG_REF="${CONFIG_REF:-main}"
FORCE=false

usage() {
  cat <<'USAGE'
Usage:
  bash scripts/install-agent-config.sh [--force]

Environment:
  CONFIG_REPOSITORY  Source repository URL.
  CONFIG_REF         Source branch or tag. Defaults to main.
  TARGET_ROOT        Target project directory. Defaults to the current Git worktree
                     or the current directory.

The installer copies the centrally managed agent configuration and skills into
the target project. Without --force it refuses to overwrite existing managed files.
USAGE
}

case "${1:-}" in
  "")
    ;;
  --force)
    FORCE=true
    ;;
  -h|--help)
    usage
    exit 0
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac

if [[ -n "${TARGET_ROOT:-}" ]]; then
  mkdir -p "$TARGET_ROOT"
  TARGET_ROOT="$(cd "$TARGET_ROOT" && pwd -P)"
elif TARGET_ROOT="$(git rev-parse --show-toplevel 2>/dev/null)"; then
  :
else
  TARGET_ROOT="$(pwd -P)"
fi

TEMP_ROOT=""
cleanup() {
  if [[ -n "$TEMP_ROOT" ]]; then
    rm -rf -- "$TEMP_ROOT"
  fi
}
trap cleanup EXIT

SCRIPT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
if [[ -f "$SCRIPT_ROOT/AGENTS.md" && -f "$SCRIPT_ROOT/.agent/PLANS.md" ]]; then
  SOURCE_ROOT="$SCRIPT_ROOT"
else
  TEMP_ROOT="$(mktemp -d)"
  git clone --depth 1 --single-branch --branch "$CONFIG_REF" \
    "$CONFIG_REPOSITORY" "$TEMP_ROOT/source"
  SOURCE_ROOT="$TEMP_ROOT/source"
fi

if [[ "$TARGET_ROOT" == "$SOURCE_ROOT" ]]; then
  echo "Refusing to install the configuration into its own source repository." >&2
  exit 1
fi

MANAGED_FILES=("AGENTS.md" ".agent/PLANS.md")

add_tree() {
  local directory="$1"
  local source_file
  [[ -d "$SOURCE_ROOT/$directory" ]] || return 0

  while IFS= read -r -d '' source_file; do
    MANAGED_FILES+=("${source_file#"$SOURCE_ROOT/"}")
  done < <(find "$SOURCE_ROOT/$directory" -type f -print0)
}

add_tree "docs"
add_tree "templates"
add_tree ".agents/skills"

CONFLICTS=()
for relative_path in "${MANAGED_FILES[@]}"; do
  if [[ -e "$TARGET_ROOT/$relative_path" && "$FORCE" != true ]]; then
    CONFLICTS+=("$relative_path")
  fi
done

if (( ${#CONFLICTS[@]} > 0 )); then
  echo "Refusing to overwrite existing managed files:" >&2
  printf '  %s\n' "${CONFLICTS[@]}" >&2
  echo "Review them and rerun with --force when replacement is intentional." >&2
  exit 1
fi

for relative_path in "${MANAGED_FILES[@]}"; do
  source_file="$SOURCE_ROOT/$relative_path"
  target_file="$TARGET_ROOT/$relative_path"
  mkdir -p "$(dirname "$target_file")"
  cp -f -- "$source_file" "$target_file"
done

echo "Installed ${#MANAGED_FILES[@]} managed agent files into $TARGET_ROOT."
echo "Codex can now discover AGENTS.md and .agents/skills/ from the project."
