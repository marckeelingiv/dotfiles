Reviewed [drive-download-20261210T055431Z-1-001.zip](file:///home/marc/Downloads/drive-download-20261210T055431Z-1-001.zip) (Ideas.md and the 7 unique slides from https://youtu.be/oYPrhYiPaMY) against our five marketing bots: RoofRefs Growth, RoofRefs_MarketOps, RoofRefs_SEO, RoofRefs_Partnerships, and RoofRefs_OKRManager.

### Current Gaps in the RoofRefs Team

1. **F1: No written skills for recurring jobs.** None of the five bots have a skills/ folder, even though Orca loads skills/<name>/SKILL.md automatically. Recurring runs rely on brief SOUL.md bullets and automation prompts instead of versioned playbooks.

2. **F2: No lessons-and-principles memory tier or self-improvement loop.** Bots store flat facts in MEMORY.md (for example [MEMORY.md](file:///home/marc/.orca/bots/roofrefs-growth/MEMORY.md)) and dated notes in memory/journal/. None capture why a correction was made, the higher-level principle behind it, or a pre-decision check against past lessons.

3. **F3: One flat approval gate on every bot.** All five bots share the same line in SOUL.md ([roofrefs-growth/SOUL.md](file:///home/marc/.orca/bots/roofrefs-growth/SOUL.md), [roofrefs-seo/SOUL.md](file:///home/marc/.orca/bots/roofrefs-seo/SOUL.md), [roofrefs-marketops/SOUL.md](file:///home/marc/.orca/bots/roofrefs-marketops/SOUL.md), [roofrefs-partnerships/SOUL.md](file:///home/marc/.orca/bots/roofrefs-partnerships/SOUL.md), [roofrefs-okrmanager/SOUL.md](file:///home/marc/.orca/bots/roofrefs-okrmanager/SOUL.md)): read and report only until told otherwise. There is no path to graduate routine internal tasks after clean runs.

4. **F4: Role drift and stale task state.** Work is split across 8 automations, 10 Growth chats, and open items that have drifted (for example, the referral attribution item is marked In progress with no running worker, and the How RoofRefs Works release item still asks about Vercel access after the DigitalOcean move). There is also no standard intake checklist before creating new bots.

### Implementation Plan (Highest Value First)

1. **A1: Add a 3-tier memory structure and a "why" feedback loop across all 5 bots.**

   - Split each bot's memory into three clear layers: MEMORY.md for always-loaded facts ("where everything lives"), memory/journal/ plus Orca Items for the dated logbook ("what we did"), and a new memory/lessons.md for principles ("why something worked or failed and what to do next time").

   - Require every bot to read memory/lessons.md before drafting recommendations or PRs, and to propose a Context / Correction / Why / Principle entry whenever you correct it.

   - Maintain one shared set of RoofRefs operating principles (minimal hosting cost on DigitalOcean, demand-first Denver pilot, verified evidence before claims, no external sends without approval) across all five bots.

2. **A2: Replace the blanket restriction with a per-bot Trust Ladder ("Observe, Correct, Trust").**

   - Add a 3-stage autonomy table to each bot's SOUL.md:

     - **Always human-gated:** external outreach or messages (roofers, referral partners, Milko), publishing, merging, deploying, spending money, connecting services.

     - **Graduates after corrections:** promoting a lesson into a skill or rule, opening routine draft PRs, updating OKRS.md targets.

     - **Autonomous now:** logging candidate lessons in memory/lessons.md, running read-only scorecards and audits, cross-bot orchestration questions, updating Orca Item logs.

   - Review trust gates during Friday OKR reviews and remove one human gate at a time once a task runs cleanly without correction.

3. **A3: Turn every recurring cadence into a bot-local skills/<job>/SKILL.md.**

   - Build one initial skill per core recurring workflow so corrections improve the playbook permanently:

     - RoofRefs Growth: monday-funnel-scorecard, owner-escalation-brief

     - RoofRefs_SEO: weekly-seo-audit

     - RoofRefs_Partnerships: weekly-referral-pipeline

     - RoofRefs_MarketOps: denver-coverage-check

     - RoofRefs_OKRManager: standup-facilitation, friday-okr-scorecard

   - Include inputs, principles check (memory/lessons.md), output format, guardrails, and a post-run lesson capture step in each skill.

4. **A4: Audit all 5 bots against the 9-point department spec and enforce one item per task.**

   - Standardize each bot's definition across the 9 fields from the video: Identity and mission, Responsibilities (removing Growth vs. OKRManager overlap), Data sources, Decision context, Actions and guardrails, Orca routing (one Orca Item per deliverable or decision), Loop cadence, Self-improvement, and Success metrics.

   - Reconcile stale items (update the DigitalOcean release blocker, resolve the idle attribution item) during the same pass.

5. **A5: Add an "Agent Factory" interview skill to RoofRefs Growth.**

   - Create skills/agent-interview/SKILL.md so any new bot or major role expansion follows the 4-step flow: you describe the job, Growth checks orca bot list for overlap and interviews you one topic at a time across the 9 spec fields, Growth drafts the full spec (SOUL.md, trust table, first SKILL.md, OKRs), and nothing is created until you approve.

6. **A6: Track bot configs, skills, and lessons in Git.**

   - Version-control SOUL.md, OKRS.md, skills/, and memory/lessons.md (excluding secrets and homeowner data) so every rule promotion and skill update is diffable and reversible.

### Defer for Now (Low ROI Today)

- **D1: Postgres + pgvector memory index.** With 5 bots and a few dozen markdown files, structured markdown searched with grep gives the same recall at zero hosting or maintenance cost. Add embeddings only if lessons grow into hundreds of files.

- **D2: Moving bot coordination to Slack.** Orca already gives you per-bot Home Chats, RoofRef Marketing Group, and Orca Items. Use the same "one channel per department, one thread per task" discipline inside Orca first.

- **D3: Per-agent model tuning and cloud worker boxes.** Optimize models and infrastructure after skills, principles, and trust gates are working reliably.

### Start Here

Implement **A1, A2, and A3** first. Together they deliver the core value of the video in Orca without adding infrastructure: bots learn why from your corrections, store those principles in memory/lessons.md, encode recurring work into skills/, and earn autonomy one task at a time.

No files or bot configs have been changed yet. Tell me whether you want to:

1. Roll out **A1 + A2 + A3** on one pilot bot first (RoofRefs Growth or RoofRefs_SEO) to test the format, or

2. Draft the **A1 + A2 + A3** templates across all five RoofRefs bots for your approval.