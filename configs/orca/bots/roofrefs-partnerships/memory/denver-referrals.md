# Denver referrals

## Operating plan

The **RoofRefs marketing team operating plan** is the authoritative source for the weekday blocks, metrics, and owner approval rules (`orca bot item show 2`). It uses America/Denver. RoofRefs Growth receives the Partnerships Friday recap and consolidates owner escalations. An escalation records the exact owner action and what can proceed independently. The owner controls outreach, publication, merging, and deployment.

The **Denver referral pipeline and Friday scorecard** item holds the working results and evidence (`orca bot item show 4`). The **RoofRefs referral attribution and reporting** item holds the owner's tag and reporting decisions (`orca bot item show 3`).

## Prior drafts

The two saved **RoofRefs Friday referrals** runs and the scorecard are the sources for deduplication. Prospect qualification covers a Denver-area audience, a specific placement where the resource fits, a public contact route, and a check for prior owner-sent outreach. Link validation covers reachability and retention of approved tags through the attribution flow.

- **RoofRefs Friday referrals run 1**. `orca agent read orca_session_id:2eb6d848-d42d-4240-8a0c-7c6dbdbe3db0`
- **RoofRefs Friday referrals run 2**. `orca agent read orca_session_id:0f297900-50ff-465e-8b93-65ec54a30deb`

## Measurement sources

- The partner log and public placement evidence establish owner-sent outreach, replies, live placements, and the mapping from partner to approved source tag.
- Aggregate landing analytics measures tagged visits. First-party production reporting measures distinct non-test projects with a homeowner-approved contractor request and the approved attribution tags. Reporting includes an Unknown bucket for missing attribution, complete Denver-date windows, and the latest complete date. [Reporting setup](https://github.com/MilkoBalakchiev/roofrefs/blob/master/tools/README.md#reporting-credential) · [Attribution report design](https://github.com/MilkoBalakchiev/roofrefs/pull/38/files)
