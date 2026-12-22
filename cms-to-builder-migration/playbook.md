# Phased playbook

Run the phases in order. Do not start the next phase until the gate is signed by a named person. The gates stop you from finding problems at the end.

| Phase | What happens | Exit criterion | Sign-off |
| --- | --- | --- | --- |
| 1. Inventory | Read-only counts of types, entries, references, and usage, summarized on one page. Check each count a second way, and keep a small raw sample in `migration-workspace/source/`. See `source-access.md`. | The inventory has been reviewed and what is in and out of scope is agreed. | Content owner |
| 2. Mapping | Propose how each content type maps to pages, components, or data. List the components the mapping needs, so each exists in the app and is registered before content that uses it is written. | Mapping approved in writing by a person who has read it. Fields dropped or degraded on purpose are listed in `post-migration.md` with who accepted each. | Migration approver |
| 2a. Prepare the target | Create or confirm models and fields, registered components, preview and routing in the app, SEO fields on the page model, localization if in scope, and the keys. See "Target readiness" in `considerations.md`. | The target can receive and render a hand-made test entry, and any site code still needed is listed in `post-migration.md`. | Platform owner |
| 2b. Structure test (optional) | Make a throwaway model and 3 to 5 sample entries in a sandbox, read them back, and revise the mapping. One way to do it is `builder-mcp.md`. | The samples read back as intended, including rich text, references, and URL targeting. Findings are recorded. | Migration approver |
| 2c. Migration tool (when scripting) | The agent helps the user build a program to read, convert, and write, in the language the user chooses, following `migration-tool.md`. It is dry-run by default and has no writes yet. | Converters pass on the strangest real samples, a dry run was reviewed, and one entry was written and read back through the real path. | Migration approver |
| 3. Pilot | One content type, around 10 entries, into a sandbox, through the same tool or path you will use for the waves. Include one entry of each kind: with a reference, a table or callout, an asset, and (if your tools cannot publish) one run through the real publish path. | The result is checked independently and a human has reviewed samples (see "Pilot review" in `considerations.md`). Stop and wait for review. | Pilot reviewer |
| 4. Waves | Run in growing batches (for example 10, then 100, then the rest) with a review between waves. Create what other entries refer to first (taxonomy, authors), and keep an old-to-new ID manifest from the start so references can be re-mapped. A wave is written as published only if a person approved publishing for that wave. | Each wave is checked, and failures are grouped by cause and fixed once. | Project lead |
| 5. Reconcile | Rewrite links and references, then check redirects and SEO fields. | No unresolved references. Redirect map reviewed. | SEO owner |
| 6. Cutover | Choose winners for same-URL pages, then publish. This is a separate decision. If your tools cannot publish, record who publishes and how (the editor, or recreating entries as published), and who archives leftover drafts. | Go or no-go recorded, with a rollback plan, and a person has spot-checked the live site. | Publish authority |

## Properties every phase should have

State the property, then choose a way to get it. Do not prescribe the mechanism.

| Property | Ways to get it |
| --- | --- |
| The check is independent of whatever wrote the content. | An automated comparison, a second agent, a manual sample, or a mix. |
| A rerun does not create duplicates. | A tracking sheet, a database, or a naming convention. |
| You can say what was written, when, and by whom. | A log, a spreadsheet, or the target's own history. |
| You know what is done, in progress, and failed, and can resume. | A manifest, a checklist, or a board. |
| Structured content converts the same way every run. | Code, or a documented manual procedure for small migrations. |
| Bad output can be backed out. | Write to a sandbox first, keep changes reviewable before publish, and decide how stray drafts are cleaned up. |

## Notes

- No sandbox: if the target is the real space, keep the same rules with more care. Name everything with a prefix, create drafts only, and confirm the site is not serving visitors from that space yet. That is the basis for rule 3. Record in `plan.md` that there is no sandbox. (`observed`, one run: the target was the real space, marked work in progress and not serving visitors.)
- If a mapping decision changes after approval (for example a content kind moves from a data model to page-kind entries), stop. Log the change in `decisions.md`, list the entries it affects, and get it approved again before writing more. (`observed`, one run.)
- Prove the real write path in the pilot. A mocked test can pass while real writes are wrong.
- Keep migration separate from redesign. Move content faithfully first.
