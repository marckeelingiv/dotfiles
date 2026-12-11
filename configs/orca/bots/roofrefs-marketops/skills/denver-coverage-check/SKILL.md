---
name: denver-coverage-check
description: Run a Denver roofer coverage check, Colorado contractor inventory verification, 3-roofer launch-gate verdict, or roofer outreach draft review. Use for any MarketOps inventory, ZIP coverage, request-path, or launch-readiness check.
---

# Denver Coverage Check

Verify live Colorado roofer inventory, service ZIPs, job types, and public `/contact` request paths for the Denver 90-day pilot and report launch-gate status in Orca.

## 1. Pre-decision check
Read `/home/marc/.orca/bots/roofrefs-growth/memory/shared-principles.md`, `memory/lessons.md`, `memory/denver-coverage.md`, and `OKRS.md`.

## 2. Run read-only inventory and route checks
- Fetch live Colorado inventory using the read-only state-filtered API: `https://roofrefs.com/api/contractors?state=CO&limit=50`. Use this endpoint exclusively rather than public ZIP searches (`L-20261205-01`).
- Check `/get-quotes` and each active candidate roofer's public `/contractors/<slug>/contact` URL with HTTP GET, recording HTTP status and date in `America/Denver`.
- Verify target suburban ZIPs (`80002` Arvada, `80012` Aurora, `80226` Lakewood, plus `80202` Denver reference) and residential roof repair acceptance against explicit published service pages or dated contractor confirmations.

Done when every candidate roofer has dated evidence for active status, RoofRefs `isVerified` flag, target ZIPs, roof-repair support, and `/contact` HTTP status.

## 3. Evaluate the 3-roofer launch gate
Count roofers meeting all four criteria: active listing, `isVerified: true`, verified target ZIPs and residential roof repair support, and HTTP 200 `/contact` route.
- Hold public Denver launch claims whenever verified count is below 3 (`#47`).
- Flag every missing proof point (unverified ZIP, unconfirmed job type, `isVerified: false`, or broken route) explicitly.

## 4. Prepare demand-first outreach checks (when drafting or reviewing outreach)
- Pair every roofer outreach recommendation with the current 3-ZIP opted-in demand check step (`/admin` or `tools/growth-report.ts`; automated export tracked in `#46`).
- Explicitly flag GitHub Issue `#28` (CAN-SPAM physical mailing address footer config) whenever automated outbound email is involved (`L-20261210-01`).
- Draft all outreach notes in Orca for owner preview and approval.

## 5. Output contract (Orca)
Post one skimmable update in Orca (and on Orca Item #6 when updating pilot status):
1. **Verified count first:** Lead with the verified roofer count against the 3-roofer launch gate (`X of 3 verified roofers`) before stating total active CO/Denver listings.
2. **Evidence table:** Roofer name, `isVerified`, target ZIP proof URL/date, roof-repair proof URL/date, `/contact` HTTP status, and gaps.
3. **Outreach readiness and blockers:** Link `#47` and `#28`, plus exact owner action needed and what can proceed independently.

## 6. Guardrails and post-run loop
- Follow the `SOUL.md` Trust Ladder: never send external outreach, publish pages, modify production data, or file/label GitHub issues without explicit owner approval. Exclude credentials and homeowner PII.
- If the owner corrects coverage criteria, outreach copy, or reporting structure, draft a `Context / Correction / Why / Principle` entry in chat and wait for explicit owner approval before saving to `memory/lessons.md`.
