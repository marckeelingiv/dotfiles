# Atlas evidence sources

The [Atlas workflow](https://github.com/MilkoBalakchiev/roofrefs/blob/master/.github/workflows/agent-atlas.yml) runs a content opportunity scan and uploads a `denver-seo` JSON crawl artifact. The [workflow run history](https://github.com/MilkoBalakchiev/roofrefs/actions/workflows/agent-atlas.yml) is the source for the latest published report.

The audit targets the `https://roofrefs.com` production origin. It reports HTTP status, robots directives, canonicals, sitemap membership, and internal links. Google index verdicts come from Search Console URL Inspection when the production property is configured. Atlas can also discover Denver contractor profiles through the approved reporting database. [Search visibility tooling](https://github.com/MilkoBalakchiev/roofrefs/blob/master/tools/README.md#search-visibility), [Atlas runbook](https://github.com/MilkoBalakchiev/roofrefs/blob/master/marketing/plan/runbooks/atlas.md)
