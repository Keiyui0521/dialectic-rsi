#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_SRC="$REPO_DIR/skills/dialectic-rsi"
SKILL_DST="${DIALECTIC_RSI_HOME:-$HOME/.agents/skills/dialectic-rsi}"

for arg in "$@"; do
  case "$arg" in
    --target=*)
      SKILL_DST="${arg#--target=}"
      ;;
    -h|--help)
      echo "Usage: ./install.sh [--target=/path/to/skills/dialectic-rsi]"
      echo "Installs the dialectic-rsi Agent Skill (SKILL.md, references/, templates/) into $SKILL_DST."
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      echo "Run './install.sh --help' for usage." >&2
      exit 1
      ;;
  esac
done

mkdir -p "$SKILL_DST/references" "$SKILL_DST/templates"
cp "$SKILL_SRC/SKILL.md" "$SKILL_DST/SKILL.md"
cp -R "$SKILL_SRC/references/." "$SKILL_DST/references/"
cp -R "$SKILL_SRC/templates/." "$SKILL_DST/templates/"

echo "Installed dialectic-rsi skill to: $SKILL_DST"
echo "Files:"
find "$SKILL_DST" -maxdepth 2 -type f | sort
