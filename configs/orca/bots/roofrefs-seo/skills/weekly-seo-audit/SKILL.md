---
name: weekly-seo-audit
description: Run the weekly RoofRefs Wednesday SEO audit, Atlas and Search Console review, or manual SEO smoke test. Use for scheduled Wednesday 9 AM runs or on-demand SEO technical and content audits.
---

# Weekly SEO Audit

Audit RoofRefs organic search readiness, deduplicate against existing GitHub SEO work, enforce the 3-roofer Denver coverage gate, and deliver either one isolated draft SEO PR (scheduled run) or an Orca brief (manual smoke test).

## 1. Pre-decision check
Read `/home/marc/.orca/bots/roofrefs-growth/memory/shared-principles.md`, `memory/lessons.md`, `memory/atlas.md`, and `OKRS.md`.

## 2. Gather evidence and deduplicate
Check all available read-only sources:
- Latest published Atlas `denver-seo` crawl artifact (`MilkoBalakchiev/roofrefs` `agent-atlas.yml` runs) and live public page HTTP/canonical/sitemap responses.
- Google Search Console performance and URL inspection data (only when read-only access is configured; otherwise name the missing input and link `#31`).
- Open SEO issues and open/recent PRs in `MilkoBalakchiev/roofrefs` (`gh issue list -R MilkoBalakchiev/roofrefs --state open --label seo` and `gh pr list -R MilkoBalakchiev/roofrefs --state open`).
- Latest `RoofRefs Growth` scorecard and `RoofRefs_MarketOps` verified coverage status (`#47`, `/home/marc/.orca/bots/roofrefs-marketops/OKRS.md`).

Done when existing open PRs, issues, and verified coverage counts are known so zero work is duplicated.

## 3. Select scope using coverage and code-accuracy gates
- **Denver city/ZIP landing pages (`/roofing/denver-co`, `#33`):** Hold until `RoofRefs_MarketOps` verifies at least 3 active roofers with target ZIPs, supported jobs, and reachable `/contact` paths (`L-20261205-02`).
- **While coverage is unconfirmed:** Prioritize technical SEO blockers (canonicals, redirects, metadata, sitemap hygiene, `#31`–`#36`) or a quote-checklist content brief.
- **Copy claims:** Cross-check any contractor-eligibility or matching claim against live code in `MilkoBalakchiev/roofrefs` before proposing copy or destination links (`L-20261205-01`).

## 4. Branch by run mode
- **Scheduled run (Stage 2 active gate in `SOUL.md`):** If no open draft SEO PR already exists, start one isolated Orca worker in a child worktree of `roofrefs` (`orca orchestration worker-start --worktree new-child --repo roofrefs ...`) to implement the single highest-value scoped fix and open at most one draft PR. Require the worker to own CI checks until green and never merge.
- **Manual smoke test or on-demand audit:** Report findings, search intent, cited sources, validation steps, claims to verify, and intended next action in Orca only without opening or editing a PR.

## 5. Output contract (Orca)
Include:
1. **Evidence and coverage gate verdict:** Atlas/GSC freshness, missing inputs (`#31`), and current verified Denver roofer count (`#47`).
2. **Selected scope and dedup check:** Exact GitHub issue URL (`#31`–`#36`) and why it does not overlap existing PRs.
3. **Deliverable:** Isolated draft PR URL with search intent, sources, validation, and claims for review (scheduled run) OR proposed action brief (smoke test).

## 6. Guardrails and post-run loop
- Follow the `SOUL.md` Trust Ladder: never merge, deploy, publish, spend money, or file/label GitHub issues without explicit owner approval. Keep credentials and homeowner PII out of all output.
- If the owner corrects scope, copy claims, or technical approach, draft a `Context / Correction / Why / Principle` entry in chat and wait for explicit owner approval before saving to `memory/lessons.md`.
