# Open questions

Working list. When one is answered, move the answer into the skill (with an evidence label) and delete it here, noting it in `CHANGELOG.md`.

## Builder behavior to confirm

- A real run (2026-12-21, reported) gave dated observations on MCP behavior, now in `builder-mcp.md`. They are not reproduced, so the REVISIT item below is only partly closed.
- REVISIT: the `observed` notes in `builder-gotchas.md` (URL targeting, same-URL pages, connector versus Write API) have no recorded date or setup. Added as "not recorded" on 2026-12-21. Either recover the details from the original pilot, or re-run the key tests (create a page with and without a `query` rule, update only the URL, read back) in a sandbox space, then add the date and setup to each note. Running the skill on a real migration today is also a chance to re-observe these.
- Same-URL priority is now documented as list position (see `builder-gotchas.md`). Still open: where an entry created through the Write API or the MCP lands in the list, whether priority is scoped per URL, per model, or per folder, whether the tie rule holds for more than two entries or partly overlapping schedules, and whether drafts are never served (implied, not stated).
- Why did a Write API update with only the URL field get ignored, while the content connector applied the same change? The Write API docs do not mention a URL field or say whether PATCH accepts `query`, so it is undocumented. Ask Builder, or test PATCH with and without `query`.
- Can the Write API set targeting at create time reliably? What does an empty rule list mean for serving?
- Rate limits and throughput for the Write API and the content connector at hundreds or thousands of entries. The Write API docs state no limits and no batch endpoint, so measure it.
- Field coverage for assets and references through each path.
- Localization: the approaches are documented (inline versus whole entry). Still open: the stored JSON shape of localized fields, how to write them through the Write API, and which approach suits migrations better.
- Which targeting attributes beyond URL and device can be set programmatically.
- Whether the page model's SEO fields (canonical, Open Graph, noindex) can be added by a space owner.

- Does `Copy to another space` carry drafts, published state, and references? Does Builder Agent's CSV import handle references, assets, or rich text? The docs do not say.
- What is the default for `published` when it is omitted on create? Does PATCH merge `data` or replace it?

- Is there any way to publish, archive, or delete through the MCP or a supported API without recreating entries? None was exposed in the run.
- Why was an explicit URL targeting rule rejected on create for page-kind models through the MCP, while an earlier note said a separate targeting input worked? Different tool, model kind, or version?
- What is the stored JSON shape of localized fields, and of rich text with embedded entries or assets? Neither was exercised.
- How does a space learn about components added in code, and why did a space list them only after the deployed site was opened in the editor?

## Scale and repeatability (untested)

- The scripted write API path in `migration-tool.md` has not been run through this skill. Test it end to end in a sandbox: dry run, one entry, a pilot, a rerun with no duplicates, a verify pass, and a rollback. Record throughput and any limits seen.

The one real run was about 100 entries, one locale, and one operator. These are still open. Each needs a test or a documented answer before the skill can make a claim about it.

- Write path at volume: a script using the Write API, with retries, rate-limit handling, and safe reruns. The Write API docs state no rate limits and no batch endpoint. Is there an upsert by external ID, or only create (always new) and replace?
- Publishing at volume: set `published` when creating, instead of recreating drafts as published and archiving by hand. What is the default when it is omitted? How are stray drafts found and cleaned up?
- Webhooks: Write API calls trigger them by default. What does a bulk run set off (rebuilds, search indexing), and how is it suppressed or throttled?
- Verification at volume: an automated, independent diff of source against target (text, fields, references, URLs), counts checked two ways, and a sampling plan for human review.
- Reading the source at volume: full exports with a read-only credential, rather than an agent paging through an MCP server.
- Assets at volume: batch upload, de-duplication, and rewriting asset URLs inside rich text.
- Localization and many spaces: locale models, the stored shape of localized fields, and how content is promoted between spaces. The docs describe copying one entry at a time in the UI.
- Many operators: concurrency, an audit trail of every write, approvals, and handoffs between teams.
- Compliance: PII passing through an AI model, data residency, and credential revocation at scale.
- Rollback at volume: how a bad wave is backed out.
- Whether to add a labeled reference implementation. `AGENTS.md` leaves it out on purpose. A separate script pipeline pilot exists (10 entries to 2 pages, scale unproven). Decide how it relates to this skill.

## Skill quality

- Does the interview work in agents other than the one that wrote it? Which ones read the skill format natively?
- Does the interview need follow-up questions to be useful, or can it run from the files alone?
- Are the starting risk ratings right? They are typical guesses and have not been checked against engagements.
- What is the shortest version of the questionnaire a team will actually complete?
- Is one `SKILL.md` enough, or should sizing and planning be separate skills?

- Which agents can load this skill from a folder outside the repo they are running in? Is a copy, a submodule, or a plugin the best way to link it into an app repo?
- Does the code-context scan find registered components reliably across frameworks and SDK versions? The scan guidance is generic and untested.
- How much app code is it appropriate for the agent to read, and what should a team review before running it on sensitive code?

## Scope

- Should a worked example per source type (structured CMS, HTML-blob CMS) be added?
- Is a reference implementation worth adding, and at what tested scale?
- Should there be a one-page quick start separate from the full questionnaire?
