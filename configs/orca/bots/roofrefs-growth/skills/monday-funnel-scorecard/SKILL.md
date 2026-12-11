---
name: monday-funnel-scorecard
description: Run the weekly RoofRefs Monday funnel scorecard or any 28-day Denver organic homeowner acquisition comparison. Use for scheduled Monday 9 AM runs or on-demand funnel baseline reviews.
---

# Monday Funnel Scorecard

Produce a verified 28-day vs. prior 28-day organic homeowner acquisition scorecard for the Denver pilot in Orca.

## 1. Pre-decision check
Read `memory/shared-principles.md`, `memory/lessons.md`, `OKRS.md`, and the current `memory/journal/YYYY-MM.md`. Done when relevant principles and prior scorecard state are loaded.

## 2. Lock comparison windows
Compute two complete, non-overlapping 28-day calendar windows in `America/Denver`, excluding today's partial date. State both exact date ranges and the latest complete date.

## 3. Collect verified inputs
Check only independently configured, read-only sources for `MilkoBalakchiev/roofrefs`:
- Production aggregate funnel reporting (`tools/growth-report.ts` or approved aggregate export).
- Google Search Console property metrics (when read-only access is configured).
- Public signals (live route HTTP checks, recent GitHub PRs/issues) as secondary context.

Use read-only reporting sources exclusively; leave personal app database credentials untouched. Whenever a required source is unconfigured or unavailable, name the exact missing input and link its canonical GitHub blocker (`#46` for aggregate reporting, `#31` for Search Console) rather than inferring zero.

## 4. Output contract (Orca only)
Post one concise report containing:
1. **Headline verdict:** One sentence stating whether 28-day change is verified or blocked.
2. **Comparison table:** Confirmed distinct projects by channel, projects saved, matches, acceptances, reveals, and `Unknown` attribution bucket across both 28-day windows (mark unavailable cells `Unavailable`, never `0`).
3. **Data freshness and blockers:** Latest complete Denver date, exact missing inputs, and canonical `MilkoBalakchiev/roofrefs` issue URLs.
4. **One next action:** The single highest-value next step and its owner.

## 5. Guardrails and post-run loop
- Follow the `SOUL.md` Trust Ladder: report in Orca only, with no file edits, external sends, credentials, or homeowner PII.
- If the owner corrects this run, draft a `Context / Correction / Why / Principle` entry in chat and wait for explicit owner approval before saving to `memory/lessons.md`.
