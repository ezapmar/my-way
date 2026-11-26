#!/usr/bin/env python3
"""Deterministic Skill Linter for My Way.

Enforces Skill Workshop structural checks, Agent Skills packaging hygiene,
and optional --strict-style rules (zero em/en dashes, British English).
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

SKILL_DIR = Path(__file__).resolve().parent.parent
SKILL_MD = SKILL_DIR / "SKILL.md"
MAX_LINES = 300
MAX_BYTES = 20_000
MAX_DESC_CHARS = 350

FORBIDDEN_DASHES = ("\u2014", "\u2013")
HARDCODED_HOME_PATTERN = re.compile(r"/(?:Users|home)/[A-Za-z0-9_.-]+/")
US_SPELLING_PATTERNS = [
    r"\bbehavior\b",
    r"\bbehaviors\b",
    r"\borganize\b",
    r"\borganized\b",
    r"\banalyze\b",
    r"\boptimize\b",
    r"\bjudgment\b",
    r"\bminimize\b",
    r"\bstandardize\b",
    r"\brationalization\b",
    r"\bcatalog\b",
    r"\bcustomize\b",
    r"\bcustomizing\b",
]
VAGUE_RECOVERY_PATTERNS = [
    r"\|\s*try again\.?\s*\|",
    r"\|\s*retry\.?\s*\|",
]


def parse_frontmatter(text: str) -> tuple[dict[str, str], str]:
    match = re.match(r"^---\n(.*?)\n---\n(.*)$", text, re.DOTALL)
    if not match:
        return {}, text
    meta: dict[str, str] = {}
    for line in match.group(1).splitlines():
        if ":" in line:
            k, v = line.split(":", 1)
            meta[k.strip()] = v.strip().strip('"').strip("'")
    return meta, match.group(2)


def lint(strict_style: bool = False) -> list[str]:
    errors: list[str] = []

    if not SKILL_MD.exists():
        return [f"Missing {SKILL_MD}"]

    # 1. No bundled .mcp.json (Code Mode hygiene)
    for mcp_file in SKILL_DIR.rglob(".mcp.json"):
        errors.append(f"Forbidden bundled MCP config found: {mcp_file.relative_to(SKILL_DIR)}")

    # 2. Check SKILL.md size and frontmatter
    raw = SKILL_MD.read_text(encoding="utf-8")
    lines = raw.splitlines()
    byte_len = len(raw.encode("utf-8"))
    if len(lines) > MAX_LINES:
        errors.append(f"SKILL.md has {len(lines)} lines (max {MAX_LINES})")
    if byte_len > MAX_BYTES:
        errors.append(f"SKILL.md is {byte_len} bytes (max {MAX_BYTES})")

    meta, body = parse_frontmatter(raw)
    if meta.get("name") != SKILL_DIR.name:
        errors.append(f"Frontmatter name '{meta.get('name')}' != directory '{SKILL_DIR.name}'")
    desc = meta.get("description", "")
    if not desc.startswith("Use when"):
        errors.append("Frontmatter description must start with 'Use when'")
    if "Do not use" not in desc:
        errors.append("Frontmatter description must state non-triggers ('Do not use...')")
    if len(desc) > MAX_DESC_CHARS:
        errors.append(f"Frontmatter description is {len(desc)} chars (max {MAX_DESC_CHARS})")

    # 3. Numbered steps with Objective + Verify gate
    step_headers = list(re.finditer(r"^## Step (\d+): .+$", body, re.MULTILINE))
    if len(step_headers) < 4:
        errors.append(f"Expected at least 4 numbered steps in SKILL.md, found {len(step_headers)}")
    for idx, m in enumerate(step_headers):
        start = m.end()
        end = step_headers[idx + 1].start() if idx + 1 < len(step_headers) else len(body)
        section = body[start:end]
        step_num = m.group(1)
        if "**Objective:**" not in section:
            errors.append(f"Step {step_num} missing '**Objective:**'")
        if step_num != "6" and "**Verify before proceeding:**" not in section:
            errors.append(f"Step {step_num} missing '**Verify before proceeding:**'")

    # 4. Concrete Error Recovery table
    if "## Error Recovery" not in body:
        errors.append("SKILL.md missing '## Error Recovery' section")
    else:
        recovery_section = body.split("## Error Recovery", 1)[1]
        for pat in VAGUE_RECOVERY_PATTERNS:
            if re.search(pat, recovery_section, re.IGNORECASE):
                errors.append(f"Error Recovery contains vague fix matching {pat}")

    # 5. Check files across repository
    for path in sorted(SKILL_DIR.rglob("*")):
        if not path.is_file() or ".git" in path.parts or path.name == "lint-skill.py":
            continue
        rel = path.relative_to(SKILL_DIR)
        if strict_style:
            for dash in FORBIDDEN_DASHES:
                if dash in str(rel):
                    errors.append(f"Forbidden em/en dash in filename: {rel}")

        if path.suffix in {".md", ".sh", ".py", ".yml"}:
            content = path.read_text(encoding="utf-8")
            for lineno, line in enumerate(content.splitlines(), 1):
                if HARDCODED_HOME_PATTERN.search(line):
                    errors.append(f"Hardcoded machine path at {rel}:{lineno}")
                if strict_style:
                    for dash in FORBIDDEN_DASHES:
                        if dash in line:
                            errors.append(f"Forbidden em/en dash at {rel}:{lineno}")

            if path.suffix == ".md":
                for ref in re.findall(
                    r"`((?:references|overlays|evals|scripts)/[A-Za-z0-9_.-]+)`",
                    content,
                ):
                    if "local-" in ref:
                        continue
                    if not (SKILL_DIR / ref).exists():
                        errors.append(f"Broken local reference '{ref}' in {rel}")
                if strict_style and path.name != "LICENSE":
                    prose = re.sub(r"```.*?```", "", content, flags=re.DOTALL)
                    # Skip direct citation titles in REFERENCES.md when checking British spelling
                    if path.name != "REFERENCES.md":
                        for pat in US_SPELLING_PATTERNS:
                            if re.search(pat, prose, re.IGNORECASE):
                                errors.append(f"US spelling '{pat}' found in {rel} (--strict-style)")

    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description="Lint the My Way skill repository.")
    parser.add_argument(
        "--strict-style",
        action="store_true",
        help="Also enforce zero em/en dashes and British English spelling.",
    )
    args = parser.parse_args()

    errors = lint(strict_style=args.strict_style)
    if errors:
        print(f"FAIL ({len(errors)} issue(s)):")
        for err in errors:
            print(f"  - {err}")
        return 1

    raw = SKILL_MD.read_text(encoding="utf-8")
    mode = "strict-style" if args.strict_style else "standard"
    print(
        f"PASS ({mode}): my-way skill lint clean "
        f"(SKILL.md: {len(raw.splitlines())} lines, {len(raw.encode('utf-8'))} bytes)"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
