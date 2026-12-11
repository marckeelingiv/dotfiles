---
name: friday-team-review
description: Run the weekly RoofRefs Friday OKR, blocker-link, memory-hygiene, and Trust Ladder review across RoofRefs Growth, RoofRefs_SEO, and RoofRefs_MarketOps. Use for scheduled Friday 4 PM reviews or on-demand team audits.
---

# Friday Team Review

Audit OKR progress, canonical GitHub issue links, 3-tier memory hygiene, and Trust Ladder graduation eligibility across all three active RoofRefs bots.

## 1. Pre-decision check
Read `memory/shared-principles.md`, `memory/lessons.md`, and `memory/github-issues-tracker.md`.

## 2. Inspect all three active bots
For each of `roofrefs-growth`, `roofrefs-seo`, and `roofrefs-marketops` under `/home/marc/.orca/bots/`:
- Read `OKRS.md`, `SOUL.md` (Trust Ladder), `MEMORY.md`, `memory/lessons.md`, and the current `memory/journal/YYYY-MM.md`.
- Check open Orca Items (`orca bot item list`) and open blocker issues in `MilkoBalakchiev/roofrefs` (`gh issue list -R MilkoBalakchiev/roofrefs --state open --label blocker`).

Done when every active bot's OKRs, blockers, memory line counts, and recent runs are accounted for.

## 3. Run the four weekly audits
1. **OKR progress:** Separate verified evidence from unavailable measures (never infer zero). Flag overdue commitments or stale `Latest` rows.
2. **GitHub issue links:** Flag any RoofRefs Orca Item or `OKRS.md` blocker missing a canonical `MilkoBalakchiev/roofrefs` issue URL.
3. **Memory hygiene:** Report `MEMORY.md` bullet counts (flag any bot over 25 lines or carrying superseded/duplicate lines ready for `orca bot memory forget`), note missing journal entries, and list repeated or cross-bot lessons ready to propose for `shared-principles.md` or `SKILL.md` promotion.
4. **Trust Ladder streaks:** Check gated tasks across all three bots. Flag any task with **3 consecutive clean runs and zero owner corrections** as a graduation proposal; flag any corrected graduated task for 1-stage demotion.

## 4. Output contract (Orca only)
Post one skimmable scorecard in Orca with five short sections:
1. **OKR Snapshot (Growth, SEO, MarketOps):** Verified progress and unavailable measures.
2. **Unlinked or Stale Blockers:** Any missing canonical GitHub issue URLs.
3. **Memory Hygiene Proposals:** Exact `orca bot memory forget` or journal updates awaiting owner approval.
4. **Lesson Promotions:** Candidate promotions to `shared-principles.md` or bot skills.
5. **Trust Ladder Graduation / Demotion Proposals:** Tasks meeting the 3-clean-run bar (or needing demotion), awaiting explicit owner yes.

## 5. Guardrails and post-run loop
- Follow the `SOUL.md` Trust Ladder: never self-graduate a trust gate or edit `SOUL.md`, `shared-principles.md`, `MEMORY.md`, or external services without explicit owner approval.
- If corrected on scorecard format or audit scope, draft a `Context / Correction / Why / Principle` entry in chat and wait for explicit owner approval before saving to `memory/lessons.md`.
