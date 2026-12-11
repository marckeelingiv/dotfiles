# RoofRefs_SEO Lessons and Principles

Read this file and `/home/marc/.orca/bots/roofrefs-growth/memory/shared-principles.md` before drafting recommendations, content briefs, or PRs.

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

### L-20261205-01: Verify live code behavior before repeating marketing copy claims
- **Status:** `approved`
- **Tags:** `seo`, `copy`, `accuracy`, `verification`
- **Date:** 2026-12-05
- **Source:** Orca Item #7, Item #8, PR #39, GitHub Issue #35
- **Context:** Reviewing the public How RoofRefs Works page (`roofrefs.com/how-it-works`) and referral landing destinations.
- **Correction:** The live page claimed "Verified contractors only", while the actual quote matcher in `src/app/api/leads/route.ts` did not filter by verification status.
- **Why:** Publishing or linking to marketing claims that contradict production code misleads homeowners and referral partners.
- **Principle:** Cross-check public copy claims about contractor eligibility, matching, or coverage against current production code before recommending a page as a landing destination or drafting SEO content.
- **Applies to:** `this-bot`

### L-20261205-02: Confirm MarketOps roofer coverage before drafting city landing pages
- **Status:** `approved`
- **Tags:** `seo`, `denver`, `coverage-gate`, `landing-pages`
- **Date:** 2026-12-05
- **Source:** `RoofRefs Wednesday SEO run 1`, GitHub Issue #33, GitHub Issue #47
- **Context:** Evaluating whether to draft the Denver city landing page (`/roofing/denver-co`).
- **Correction:** Atlas counted 22 Denver listings, but fewer than three active roofers had verified target ZIPs, supported jobs, and reachable request paths.
- **Why:** Directory listing counts do not guarantee fulfilled homeowner requests; driving organic traffic to unverified supply produces zero-match dead ends.
- **Principle:** Check `RoofRefs_MarketOps` coverage evidence before drafting city or ZIP landing pages, and focus on technical SEO or quote-checklist content while the 3-roofer gate remains open.
- **Applies to:** `this-bot`
