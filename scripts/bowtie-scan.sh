#!/usr/bin/env bash
# Code Mode helper for My Way Step 5: inspect git diff and flag touched
# upstream/downstream veins deterministically with bounded output.
#
# Usage:
#   bash scripts/bowtie-scan.sh              # scan working tree + staged diff
#   bash scripts/bowtie-scan.sh origin/main  # scan branch diff against base ref
#
# Optional per-repo custom veins:
#   Add .my-way-veins.conf in the target repo root using pipe-separated lines:
#   LABEL|EXTENDED_REGEX|CHECK_GUIDANCE

set -euo pipefail

GIT_BIN="/usr/bin/git"
if [ ! -x "$GIT_BIN" ]; then
  GIT_BIN="$(command -v git)"
fi

BASE_REF="${1:-}"

if ! "$GIT_BIN" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "ERROR: not inside a git repository."
  exit 1
fi

REPO_ROOT="$("$GIT_BIN" rev-parse --show-toplevel)"

if [ -n "$BASE_REF" ]; then
  FILES="$("$GIT_BIN" -c core.quotepath=false diff --name-only "$BASE_REF"...HEAD)"
  STAT="$("$GIT_BIN" -c core.quotepath=false diff --stat "$BASE_REF"...HEAD)"
  DIFF_TEXT="$("$GIT_BIN" diff --unified=0 "$BASE_REF"...HEAD)"
else
  FILES="$({ "$GIT_BIN" -c core.quotepath=false diff --name-only; "$GIT_BIN" -c core.quotepath=false diff --cached --name-only; } | sort -u)"
  STAT="$("$GIT_BIN" -c core.quotepath=false diff --stat; "$GIT_BIN" -c core.quotepath=false diff --cached --stat)"
  DIFF_TEXT="$("$GIT_BIN" diff --unified=0; "$GIT_BIN" diff --cached --unified=0)"
fi

if [ -z "$FILES" ]; then
  echo "No changed tracked files detected."
  exit 0
fi

FILE_COUNT="$(printf '%s\n' "$FILES" | wc -l | tr -d ' ')"
echo "=== Bowtie Diff Scan ($FILE_COUNT file(s)) ==="
printf '%s\n' "$STAT" | head -n 30
STAT_LINES="$(printf '%s\n' "$STAT" | wc -l | tr -d ' ')"
if [ "$STAT_LINES" -gt 30 ]; then
  echo "... ($((STAT_LINES - 30)) more stat line(s) omitted; run git diff --stat for full list)"
fi

echo ""
echo "=== Triggered Veins to Verify (Backward & Forward) ==="

CODE_FILES="$(printf '%s\n' "$FILES" | grep -Ev '(\.md$|^docs/)' || true)"
FLAGGED=0

check_pattern() {
  local scope="$1"
  local label="$2"
  local pattern="$3"
  local guidance="$4"
  local matches count
  matches="$(printf '%s\n' "$scope" | grep -Ei "$pattern" || true)"
  if [ -n "$matches" ]; then
    FLAGGED=$((FLAGGED + 1))
    count="$(printf '%s\n' "$matches" | wc -l | tr -d ' ')"
    echo "[$label] ($count file(s))"
    printf '%s\n' "$matches" | head -n 10 | sed 's/^/  - /'
    if [ "$count" -gt 10 ]; then
      echo "  ... ($((count - 10)) more)"
    fi
    echo "  Check: $guidance"
  fi
}

check_pattern "$CODE_FILES" "UPSTREAM: Routes / Controllers / Auth / Policies" \
  "(route|controller|handler|policy|middleware|guard|auth|permission|request|validator)" \
  "Verify sibling/legacy routes (v1/v2/mobile/import/generic-delete), full role matrix, and missing-key vs null handling."

check_pattern "$CODE_FILES" "PIVOT: Schema / Migrations / Models" \
  "(migration|schema|model|entity|repository|prisma|drizzle|alembic)" \
  "Verify tenant scoping, soft-delete/status filters, safe locks (NOT VALID + VALIDATE, working down()), and legacy backfill edits."

check_pattern "$CODE_FILES" "DOWNSTREAM: Billing / Compliance / Security" \
  "(billing|invoice|payment|payroll|tax|ledger|payout|compliance|consent|gdpr|secret|token)" \
  "HARD GATE: Emit [DECISION REQUIRED] and verify historical/financial side effects with domain owner + --dry-run."

check_pattern "$CODE_FILES" "DOWNSTREAM: Caches / Reports / Exports / Widgets" \
  "(cache|report|pdf|excel|csv|export|widget|summary|analytics)" \
  "Verify cache invalidation / version bumps, shared calculation source across UI/PDF/exports, text cell formatting, and widget parity."

check_pattern "$CODE_FILES" "DOWNSTREAM: Translations / Labels / Templates" \
  "(lang/|i18n|locales?/|template.*\.(xlsx|csv)|import)" \
  "Verify exact import header matching, static template sync, fallback locales, and all app locale files."

check_pattern "$CODE_FILES" "DOWNSTREAM: Frontend / UI / Mobile" \
  "(\.component\.|\.store\.|\.html$|\.scss$|\.css$|\.tsx?$|\.jsx?$|mobile/)" \
  "Run static type checker (e.g. tsc --noEmit), verify loading/empty/error/filled states, design tokens, and mobile parity."

# Load optional per-repo or parent-workspace custom veins from .my-way-veins.conf
PARENT_ROOT="$(dirname "$REPO_ROOT")"
for CUSTOM_CONF in "$REPO_ROOT/.my-way-veins.conf" "$PARENT_ROOT/.my-way-veins.conf"; do
  if [ -f "$CUSTOM_CONF" ]; then
    while IFS='|' read -r c_label c_pattern c_guidance; do
      case "$c_label" in
        ""|\#*) continue ;;
      esac
      if [ -n "$c_pattern" ] && [ -n "$c_guidance" ]; then
        check_pattern "$CODE_FILES" "CUSTOM: $c_label" "$c_pattern" "$c_guidance"
      fi
    done < "$CUSTOM_CONF"
  fi
done

if [ "$FLAGGED" -eq 0 ]; then
  echo "No high-risk vein patterns matched by filename. Still verify direct callers and tests."
fi

echo ""
echo "Reminder: verify real executed test count > 0, run static type/lint checks, and wait for chat approval before push/PR/deploy."
