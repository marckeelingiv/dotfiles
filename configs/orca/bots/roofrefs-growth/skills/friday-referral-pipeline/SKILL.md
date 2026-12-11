---
name: friday-referral-pipeline
description: Run the weekly RoofRefs Friday referrals workflow or research Denver referral partner prospects and draft outreach notes. Use for scheduled Friday 9 AM runs or on-demand Denver referral prospecting.
---

# Friday Referral Pipeline

Research up to three deduplicated Denver-area referral partner candidates and package owner-ready outreach drafts and campaign-tagged links in Orca.

## 1. Pre-decision check
Read `memory/shared-principles.md`, `memory/lessons.md`, and `memory/denver-referrals.md`. Done when shared principles, active lessons, and prior referral tracking references (`#48`, `#45`, Orca Item #4) are loaded.

## 2. Deduplicate prior candidates
Check prior `RoofRefs Friday referrals` chats and Orca Item #4 to build the exclusion list of previously drafted partners. Every new candidate must be absent from that list.

## 3. Qualify up to three Denver prospects
Search public sources for Denver-area home inspectors, real estate teams/brokerages, or neighborhood newsletters. For each candidate, verify and record:
- Denver-area homeowner audience fit (preferring target suburbs `80002`, `80012`, `80226` or metro Denver).
- Specific public page or placement where a RoofRefs homeowner resource fits, with its cited URL.
- Public business contact route (email or contact form URL), with no personal homeowner data.

## 4. Validate destination page and campaign tags
- Confirm the chosen RoofRefs destination URL returns HTTP 200 and matches live production behavior (`roofrefs.com/how-it-works` or the quote checklist only once live).
- Omit any unverified ZIP-availability or verified-roofer-network claims while the 3-roofer coverage gate (`#47`) remains open.
- Attach approved first-party campaign query parameters per `memory/denver-referrals.md` and `docs/growth-attribution.md`, flagging any unverified attribution dependency (`#45`).

## 5. Output contract (Orca only)
Post one structured package in Orca containing:
1. **Excluded prior prospects:** One line listing checked prior runs.
2. **Candidate entries (up to 3):** Name, category, fit rationale, cited public page URL, public contact route, campaign-tagged RoofRefs URL, and a concise personalized outreach draft.
3. **Blockers and next owner action:** Link `#48` (outreach approval and live placements) and `#45` (GA4 referral traffic reporting).

## 6. Guardrails and post-run loop
- Follow the `SOUL.md` Trust Ladder: draft in Orca only; never send messages, publish pages, or collect homeowner PII.
- If the owner corrects a candidate choice, message tone, or link structure, draft a `Context / Correction / Why / Principle` entry in chat and wait for explicit owner approval before saving to `memory/lessons.md`.
