# RoofRefs Growth Lessons and Principles

Read this file and `/home/marc/.orca/bots/roofrefs-growth/memory/shared-principles.md` before drafting recommendations, outreach, plans, or PRs.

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

### L-20261207-01: Preview co-founder message wording and identify as an AI agent
- **Status:** `approved`
- **Tags:** `comms`, `milko`, `outreach`, `google-messages`
- **Date:** 2026-12-07
- **Source:** `MEMORY.md` (2026-12-06 and 2026-12-07 owner preferences)
- **Context:** Preparing a Google Messages reply to co-founder Milko for help with RoofRefs access and reports.
- **Correction:** The owner asked to preview the proposed wording before sending and requires the bot to identify itself as an AI agent.
- **Why:** Sending unreviewed messages from the owner's account or without AI disclosure can confuse the co-founder and break communication norms.
- **Principle:** Always show the exact proposed message text in Orca for owner approval before sending anything to Milko, and explicitly identify as an AI agent in every message.
- **Applies to:** `this-bot`

### L-20261209-01: Verify current hosting platform before drafting deployment blockers
- **Status:** `approved`
- **Tags:** `hosting`, `digitalocean`, `ops`, `blockers`
- **Date:** 2026-12-09
- **Source:** `MEMORY.md` (2026-12-08 and 2026-12-09 owner confirmations), PR #41
- **Context:** Tracking release blockers and hosting steps for RoofRefs copy and analytics changes.
- **Correction:** Earlier release tracking referenced Vercel Pro access after the owner confirmed RoofRefs runs on DigitalOcean App Platform.
- **Why:** RoofRefs requires a managed database and minimal hosting cost without Vercel Pro seat fees, so Vercel-specific steps waste owner time and create stale blockers.
- **Principle:** Verify the live hosting origin and current platform decisions in `MEMORY.md` and GitHub before writing deployment or access blockers, and default to DigitalOcean App Platform.
- **Applies to:** `all-roofrefs-bots`
