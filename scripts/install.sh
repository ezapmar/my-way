#!/usr/bin/env bash
# Cross-agent installer for My Way.
# Dry-run by default. Works on macOS and Linux with zero extra dependencies.
#
# Usage:
#   bash scripts/install.sh                          # preview global symlinks
#   bash scripts/install.sh --apply                  # install global symlinks
#   bash scripts/install.sh --repo /path/to/repo --apply
#   bash scripts/install.sh --uninstall --apply      # remove symlinks pointing here

set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APPLY=0
UNINSTALL=0
EXTRA_REPOS=()

while [ "$#" -gt 0 ]; do
  case "$1" in
    --apply)
      APPLY=1
      shift
      ;;
    --uninstall)
      UNINSTALL=1
      shift
      ;;
    --repo)
      if [ "$#" -lt 2 ]; then
        echo "ERROR: --repo requires a directory path."
        exit 1
      fi
      EXTRA_REPOS+=("$2")
      shift 2
      ;;
    -h|--help)
      sed -n '2,10p' "$0"
      exit 0
      ;;
    *)
      echo "ERROR: unknown argument '$1'. Use --help for usage."
      exit 1
      ;;
  esac
done

TARGETS=(
  "$HOME/.claude/skills/my-way"
  "$HOME/.agents/skills/my-way"
  "$HOME/.gemini/config/skills/my-way"
)

for repo in "${EXTRA_REPOS[@]:-}"; do
  if [ -n "$repo" ]; then
    TARGETS+=("${repo%/}/.claude/skills/my-way")
  fi
done

echo "Source: $SOURCE_DIR"
if [ "$UNINSTALL" -eq 1 ]; then
  ACTION="UNINSTALL"
else
  ACTION="INSTALL"
fi
if [ "$APPLY" -eq 0 ]; then
  echo "Mode: DRY-RUN ($ACTION) - pass --apply to make changes"
else
  echo "Mode: APPLY ($ACTION)"
fi
echo ""

for target in "${TARGETS[@]}"; do
  parent="$(dirname "$target")"

  if [ "$UNINSTALL" -eq 1 ]; then
    if [ -L "$target" ]; then
      current="$(readlink "$target")"
      if [ "$current" = "$SOURCE_DIR" ]; then
        echo "REMOVE symlink: $target"
        if [ "$APPLY" -eq 1 ]; then
          rm "$target"
        fi
      else
        echo "SKIP (points elsewhere): $target -> $current"
      fi
    else
      echo "SKIP (not a symlink): $target"
    fi
    continue
  fi

  if [ -L "$target" ]; then
    current="$(readlink "$target")"
    if [ "$current" = "$SOURCE_DIR" ]; then
      echo "OK (already linked): $target -> $current"
      continue
    fi
    echo "UPDATE symlink: $target (was $current -> $SOURCE_DIR)"
    if [ "$APPLY" -eq 1 ]; then
      rm "$target"
      ln -s "$SOURCE_DIR" "$target"
    fi
  elif [ -e "$target" ]; then
    echo "SKIP (non-symlink path exists): $target"
  else
    echo "LINK: $target -> $SOURCE_DIR"
    if [ "$APPLY" -eq 1 ]; then
      mkdir -p "$parent"
      ln -s "$SOURCE_DIR" "$target"
    fi
  fi
done

if [ "$APPLY" -eq 0 ]; then
  echo ""
  echo "No files were modified. Re-run with --apply to proceed."
fi
