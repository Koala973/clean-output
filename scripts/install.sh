#!/usr/bin/env bash
set -euo pipefail

# Install clean-output once into ~/.agents/skills/clean-output
# and symlink it into every detected AI coding agent on this machine.
# Pass --lock on macOS/Linux to mark the skill directory read-only so
# autonomous agents cannot modify it during normal tasks.

LOCK=0
UNLOCK=0
for arg in "$@"; do
  case "$arg" in
    --lock) LOCK=1 ;;
    --unlock) UNLOCK=1 ;;
    -h|--help)
      echo "Usage: bash scripts/install.sh [--lock | --unlock]"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$(cd "$SCRIPT_DIR/.." && pwd)/skills/clean-output"
TARGET_BASE="${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"
TARGET_DIR="$TARGET_BASE/clean-output"

unlock_target() {
  if [[ -d "$TARGET_DIR" ]]; then
    if command -v chflags >/dev/null 2>&1; then
      chflags -R nouchg "$TARGET_DIR" 2>/dev/null || true
    fi
    chmod -R u+w "$TARGET_DIR" 2>/dev/null || true
  fi
}

lock_target() {
  find "$TARGET_DIR" -type f -exec chmod 444 {} +
  find "$TARGET_DIR" -type d -exec chmod 555 {} +
  if command -v chflags >/dev/null 2>&1; then
    find "$TARGET_DIR" -type f -exec chflags uchg {} +
    find "$TARGET_DIR" -depth -type d -exec chflags uchg {} +
  fi
}

if [[ "$UNLOCK" -eq 1 ]]; then
  unlock_target
  echo "Unlocked: $TARGET_DIR"
  exit 0
fi

mkdir -p "$TARGET_BASE"
unlock_target
rm -rf "$TARGET_DIR"
cp -R "$SRC_DIR" "$TARGET_DIR"

PLATFORM_DIRS=(
  "$HOME/.gemini/config/skills"
  "$HOME/.codex/skills"
  "$HOME/.claude/skills"
  "$HOME/.cursor/skills"
  "$HOME/.zcode/skills"
)

LINKED=0
for dir in "${PLATFORM_DIRS[@]}"; do
  parent="$(dirname "$dir")"
  if [[ -d "$parent" ]]; then
    mkdir -p "$dir"
    ln -sfn "$TARGET_DIR" "$dir/clean-output"
    echo "Linked: $dir/clean-output -> $TARGET_DIR"
    LINKED=$((LINKED + 1))
  fi
done

if [[ "$LOCK" -eq 1 ]]; then
  lock_target
  echo "Locked read-only: $TARGET_DIR"
fi

echo "Installed clean-output to $TARGET_DIR ($LINKED platform link(s) updated)."
