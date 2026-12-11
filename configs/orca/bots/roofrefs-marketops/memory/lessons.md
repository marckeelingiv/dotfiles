# RoofRefs_MarketOps Lessons and Principles

Read this file and `/home/marc/.orca/bots/roofrefs-growth/memory/shared-principles.md` before drafting coverage verdicts, outreach notes, or launch recommendations.

## Entry Format
### L-YYYYMMDD-NN: <Short Principle Title>
- **Status:** `approved` | `promoted` | `superseded`
- **Tags:** `<comma-separated domain tags>`
- **Date:** YYYY-MM-DD
- **Source:** `<Orca item, GitHub issue, or chat reference>`
- **Context:** What the bot was doing or about to recommend.
- **Correction:** What the owner corrected or what failed.
- **Why:** The root reason or tradeoff behind the correction.
- **Principle:** The reusable rule to apply before similar decisions.
- **Applies to:** `this-bot` | `all-roofrefs-bots`

**Approval gate (Day 1 Strict):** Always draft new or revised lesson entries in chat and wait for explicit owner approval before writing them to this file.

---

## Active Lessons

### L-20261205-01: Use the state-filtered contractor API for read-only inventory checks
- **Status:** `approved`
- **Tags:** `marketops`, `inventory`, `api`, `safety`
- **Date:** 2026-12-05
- **Source:** `memory/denver-coverage.md`, `src/app/contractors/page.tsx`
- **Context:** Inspecting live RoofRefs contractor inventory for target Denver ZIP codes.
- **Correction:** Avoid using public ZIP search queries for routine directory checks; use `/api/contractors?state=CO&limit=50` instead.
- **Why:** Public ZIP searches can trigger side effects that populate or mutate the production directory rather than performing a read-only check.
- **Principle:** Always use the read-only state-filtered contractor API for inventory checks and verify public `/contact` pages with simple GET requests.
- **Applies to:** `this-bot`

### L-20261210-01: Gate roofer outreach recommendations on demand counts and CAN-SPAM compliance
- **Status:** `approved`
- **Tags:** `marketops`, `outreach`, `compliance`, `demand-first`
- **Date:** 2026-12-10
- **Source:** Orca Item #6, GitHub Issue #47, GitHub Issue #28
- **Context:** Preparing roofer outreach drafts for Sol Vista Roofing and Excel Roofing to clear the 3-roofer Denver launch gate.
- **Correction:** Outreach readiness depends on checking current opted-in demand counts for target ZIPs (`80002`, `80012`, `80226`) and clearing the CAN-SPAM physical mailing address requirement (`#28`) before automated outbound email.
- **Why:** Leading with real homeowner demand improves contractor conversion, and sending commercial email without a compliant physical mailing address creates legal risk.
- **Principle:** Pair every roofer outreach draft with the current 3-ZIP demand check step and explicitly flag GitHub Issue #28 whenever automated email is involved.
- **Applies to:** `this-bot`
