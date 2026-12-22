# Considerations by area

Walk each area before the pilot and again before cutover. Tick an item only when someone owns it.

## Content fidelity
- [ ] Rich text: custom marks, tables, embedded entries and assets, nested lists, legacy HTML. Decide what degrades and who accepts it.
- [ ] Whitespace and encoding: smart quotes, non-breaking spaces, emoji, and HTML entities produce diffs that look like bugs.
- [ ] Dates, time zones, number and currency formats, and scheduled content.
- [ ] Content that depends on old rendering: shortcodes, template logic, fields that only make sense in the old front end.
- [ ] Audit for dead and duplicate content before migrating.

## Target readiness
- [ ] Models and fields exist for the mapping, including a source ID field on every model that will hold migrated entries.
- [ ] Every component the mapping needs is built, registered, and visible in the space before content that uses it is written. A component added in code may not show in the space until the deployed site is opened in the editor (`observed`, one run).
- [ ] Preview and draft mode work in the app, and a hand-made test entry renders.
- [ ] The app's routes cover every model you will migrate, and a layout does not mount a second content block for another model.
- [ ] SEO fields exist on the page model, and the app renders them.
- [ ] Header, footer, sitemap, and other site-wide pieces exist or are on `post-migration.md`.
- [ ] Localization is enabled and the space's plan allows it, if in scope.
- [ ] Keys exist, are scoped, and have a named holder.

## Structure and references
- [ ] Reference graph: circular links, shared components used on many pages, links to deleted or unpublished entries.
- [ ] Inline versus shared: a component copied into every page cannot be updated centrally later.
- [ ] Draft versus published state: a published entry can link to an unpublished one.
- [ ] Version history: confirm whether it is needed. Teams often assume it migrates (opinion).
- [ ] Ordering: list order, featured items, curated collections.

## URLs, SEO, and discoverability
- [ ] URL map, 301 redirects, canonical URLs, hreflang, sitemaps, robots rules.
- [ ] App-side code: a catch-all route shadowing the home page, a layout that mounts a second content block for another model (the editor then warns of a model-name mismatch), metadata and sitemap generation. Seen in one run as site bugs, not content bugs.
- [ ] Meta titles, descriptions, Open Graph, structured data, and which target fields hold them.
- [ ] Same-URL handling and cutover order: which page wins, and when the old URL stops serving.
- [ ] Internal links inside rich text rewritten to new paths.
- [ ] Redirect map: every old URL (from the source, a sitemap, analytics, or a crawl) maps to a new URL or an intentional removal, and the SEO owner has reviewed it.
- [ ] Before and after crawl: compare status codes, titles, canonicals, and internal links, for a sample or all pages.
- [ ] After cutover: spot-check the redirects and watch crawl errors for the agreed period.

## Assets
- [ ] Hot-linked versus copied assets, and what happens to old URLs.
- [ ] De-duplication, alt text, focal points, crops, formats, and sizes.
- [ ] Rights and expiry on licensed images, and private or gated files.
- [ ] Asset URLs that appear inside rich text and other fields, not only asset fields.

## Scale and reliability
- [ ] Rate limits on both sides, and a realistic run window.
- [ ] Safe reruns: a crash must not create duplicates.
- [ ] Unknown outcomes: after a timed-out create, look the entry up before recreating it. A repeated create call makes a new entry each time, per the Builder docs.
- [ ] A record of what is done, in progress, and failed, so a run can resume.
- [ ] Back-out plan, including how stray drafts are cleaned up.
- [ ] Concurrency: two operators or two runs touching the same entry.

## Quality and testing
- [ ] The check is independent of whatever wrote the content.
- [ ] Check how content is served, not only what is stored. A page can hold the right URL field and still not be served at that URL.
- [ ] Sampling plan: how many entries per type a human reviews, and who.
- [ ] Visual comparison for key templates.
- [ ] Long text and rich text: read back and diff, not only spot-check.
- [ ] Acceptance criteria written before the pilot.
- [ ] Edge-case content: collect the strangest few percent of real content early (a rule of thumb, not measured).

## Pilot review (what a person checks)
- [ ] Open a handful of pilot entries in Builder's editor and compare each with the source.
- [ ] Rendered page: layout, images, and components look right at desktop and mobile widths.
- [ ] Rich text: headings, lists, tables, links, and any embeds survived.
- [ ] Links and references point to the right target entries and pages.
- [ ] URL, targeting rule, SEO fields, and published state are as agreed.
- [ ] Anything the agent cannot see, such as brand and tone, and content that looks right but is wrong. Record who reviewed and what they accepted.

## People and governance
- [ ] Named owners for mapping approval, content review, publish authority, and go or no-go.
- [ ] Content freeze or delta plan for edits made during the run.
- [ ] Editor training and workflow changes.
- [ ] One status view that everyone with a stake can check.
- [ ] A mapping nobody read is not an approval.

## Security, privacy, and compliance
- [ ] Credentials: scoped, revocable, a named holder, revoked when done.
- [ ] PII and regulated content: where it may be processed, and whether it may pass through an AI model or third-party connector.
- [ ] Data residency, and logs that do not leak content.
- [ ] A record of every write and who or what made it.
- [ ] Roles and permissions, which rarely map one to one.

## Integrations
- [ ] Webhooks, preview environments, search indexing, analytics tags, and A/B tools tied to the old CMS.
- [ ] Builder webhooks: Write API calls trigger them by default. Decide whether bulk writes should fire rebuilds and notifications, and who is told. (documented, see `builder-gotchas.md`)
- [ ] Commerce, CRM, and personalization integrations, including IDs that embedded content refers to.
- [ ] Build and deploy pipelines, and CDN or cache invalidation.
- [ ] Third parties that fetch content from the old system.

## Post-launch
- [ ] Monitoring for 404s, redirect loops, and traffic or error spikes in the first days.
- [ ] A hypercare window with a named contact, and a list of what will not be fixed.
- [ ] Decommissioning the old CMS and archiving what it held.
- [ ] Cleaning up migration leftovers: test pages, fixtures, stray drafts.
- [ ] A tracker for follow-ups that are not migration: site code, launch tasks, cleanup, accepted losses, and checks on the deployed site.

## Most often forgotten
- Redirects and internal links, the most common cause of an SEO drop.
- A content freeze or delta plan.
- Who publishes, and in what order.
- What you accept losing, in writing.
- A baseline for success.
- Asset URLs inside rich text.
- Cleanup of test data.
