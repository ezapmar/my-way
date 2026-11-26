# Bowtie Vein Catalogue and Bidirectional Verification

Load during Step 1 (mapping) and Step 5 (bidirectional verification) on Standard and Project tasks.

```text
  UPSTREAM (Incoming Veins)                 PIVOT                 DOWNSTREAM (Outgoing Veins)
  -------------------------                 -----                 ---------------------------
  Web UI / Mobile / Onboarding  \                               / DB schema, constraints, backfill
  REST v1, v2, internal, legacy  \                             /  Caches, read models, search indexes
  CSV / Excel imports & webhooks  ====> [ MINIMAL PIVOT ] ====>   Reports, PDFs, exports, widgets
  Crons, queues, observers       /                             \  Static templates, i18n, mobile parity
  Backfills & legacy rows       /                               \ Billing, compliance, notifications
  Auth, roles, feature flags   /                                 \ Rollback, monitoring, docs
```

---

## 1. Upstream Veins (Trace Backward: What Feeds This Pivot?)

For each row, check in code whether this vein reaches your change:

| Vein | Check in Code | Common Failure |
|---|---|---|
| **Web & Mobile clients** | Do both web and mobile call this endpoint? Do they omit optional keys, format numbers differently, or pass trust-me flags (`isAdmin`)? | Client omits optional keys -> `Undefined key` crash; server trusts client role flag instead of deriving permissions server-side. |
| **Sibling & legacy routes** | Are there v1/v2 twins, legacy endpoints, admin tools, or generic file/delete routes touching the same record? | New route checks lock/auth; legacy twin or generic delete endpoint bypasses it completely. |
| **Imports & webhooks** | Can data arrive via CSV/Excel import, bulk API, or external webhook? How are headers matched and bad rows isolated? | Header matched by translated UI label; one invalid row halts the batch; loop accumulator not reset between rows. |
| **Crons, queues & observers** | Do scheduled jobs, workers, or model observers write or mutate this table? | Observer silently auto-creates rows, masking test cases meant to cover legacy flat records. |
| **Backfills & historical rows** | What partial shapes exist in production from older schema versions (null status, missing defaults)? | First edit on a backfilled row overwrites or corrupts existing fields. |
| **Missing vs `null` fields** | Does update logic separate "key omitted" from "explicitly cleared to `null`"? | Omitted field silently wipes saved data; empty update deletes a record without explicit delete intent. |
| **Auth, roles & entitlements** | Can the caller act on the target user/tenant? Check every role variant (member, manager, admin, multiple owners, inactive/departed user). | Reject endpoint checks manager role; approve endpoint does not. Inactive or departed users still counted as active. |
| **Flags & time boundaries** | Are start date, end date, `endOfDay`, and initial flag loading checked across every branch? | Rule applied on admin-entry branch but missed on user-entry branch; last day missed without `endOfDay`. |

---

## 2. Downstream Veins (Trace Forward: Where Does the Ripple Stop?)

Walk step by step from the pivot to every consumer:

| Vein | Check in Code | Common Failure |
|---|---|---|
| **DB, migrations & sync** | Are constraints safe (`NOT VALID` + `VALIDATE`, `lock_timeout`, working `down()`)? Do legacy writers stay synced via one helper? | Column width too narrow for real values; legacy flat write drifts out of sync with new table. |
| **Caches & read models** | Do Redis, search indexes, summary tables, or versioned report caches hold stale derived values? | Calculation fixed, but cached summaries stay stale until an explicit `--dry-run` recalculation runs. |
| **Reports, PDFs & exports** | Do list views, PDFs, dynamic reports, and CSV/Excel exports share one calculation source and format? | Export converts text codes like `"11.2000"` into numeric `11.2`; decimal separators differ across UI and export. |
| **Templates & i18n** | If a label, enum, or error key changed: are static import templates, fallback locales, and all app locales synced? | Renaming English UI labels breaks exact-match import column headers; dynamic code emits undefined translation keys. |
| **Widgets & mobile parity** | Do dashboard widgets or mobile hooks duplicate status, visibility, or scoring rules? | Main screen works, while dashboard card or mobile preview breaks on a new status. |
| **Billing, compliance & legal** | Does this field feed invoices, tax/statutory codes, entitlements, or legal notices? | Status edit silently shifts tax/billing calculation for historical records. |
| **Mails, push & error shapes** | Are error paths clean (no stack traces, raw translation keys, or silent HTTP 200 on no-op)? | Notification fires for hidden items; silent 200 masks a rejected write. |
| **Monitoring, rollback & docs** | Are logs/metrics in place, rollback safe, and module docs / API guides updated? | Feature ships with stale client guide or no way to disable quickly via flag. |

---

## 3. Bidirectional Verification Pass (Step 5)

Run both passes on the **actual `git diff`** (never from memory):

1. **Backward pass (Entry -> Pivot):** Confirm each mapped upstream vein has test or code proof that valid inputs succeed AND invalid/unauthorised inputs fail cleanly (403/422, no silent 200), with no sibling route or parallel branch missed.
2. **Forward pass (Pivot -> Exit):** Trace the changed record or payload through every downstream consumer listed in Step 1. Confirm each is still valid, updated in this diff, or explicitly noted under `Deliberately left` / `Not verified`.
3. **Fresh evidence pass:** Run real linters, type checks, and tests; verify executed test count > 0.
