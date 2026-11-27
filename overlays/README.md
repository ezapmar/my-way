# Additive Repository Overlays

Keep `my-way` generic and clean while enforcing your team's real production rules privately inside each work repository.

This follows Uber Engineering's layered configuration idea: **global `my-way` defines the universal workflow; repo overlays add domain-specific veins and gates without forking core.**

---

## How to Set Up a Team Overlay (2 Minutes)

1. Copy `overlays/example-saas-overlay.md` into your work repository (for example `.claude/skills/my-way-overlay.md` or a section in your repo's `CLAUDE.md` / `AGENTS.md`).
2. Replace the example bullets with your team's actual architecture invariants, test runner quirks, compliance gates, and recurring PR/QA findings.
3. *(Optional)* Add a `.my-way-veins.conf` file at your repo root (or parent multi-repo workspace folder) so `scripts/bowtie-scan.sh` automatically flags your domain's high-risk paths during Step 5:

```text
# Format: LABEL|EXTENDED_REGEX|CHECK_GUIDANCE
# Lines starting with # are ignored.
DOWNSTREAM: Billing & Tax|(billing|invoice|tax|ledger|payout)|Require domain sign-off and --dry-run on historical recalculations.
DOWNSTREAM: Mobile Parity|(mobile|react-native|ios|android)|Confirm mobile clients parse updated fields and new statuses cleanly.
```

4. Keep any private company overlays out of public forks. (Files named `overlays/local-*.md` are gitignored in this repo.)
