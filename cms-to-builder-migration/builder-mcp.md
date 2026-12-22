# Optional: test your data structure with an agent and the Builder MCP

This note is optional and tool-specific. The rest of the skill works without it. Facts about Builder itself live in `builder-gotchas.md`. This note is how to use the MCP, and what one run saw. If you will write the import as a script against the write API, see `migration-tool.md`. The MCP is then most useful for exploring the space and reading content back. Use it when you have an agent connected to Builder's MCP server ([docs](https://www.builder.io/c/docs/mcp-builder-server)) and want to check the mapping on a few entries before writing a migration script.

## Why

The mapping is the highest-leverage decision, and the pilot is a bad place to find out it is wrong. A structure test makes a throwaway model and a few entries in a sandbox, reads them back, and shows how your content really lands. It answers "does this shape work?" It does not answer "does this scale?"

## Where it fits

Between Mapping and Pilot in `playbook.md`, as phase 2b. Its output is a revised mapping and a short list of observed behaviors, not migrated content.

## Safety (these follow the firm rules in `SKILL.md`)

- Sandbox space only. Before any write, confirm which space the agent is connected to and that it is the sandbox. If you cannot tell, stop and ask. If you have no sandbox and the target is the real space, see "No sandbox" in `playbook.md`.
- Drafts only. Nothing is published.
- Name everything with a prefix (for example `mig-test-`) so it can be found and removed.
- Creating models is a change to the space. Confirm in the questionnaire who may create models, and get that person's go-ahead.
- Use a few real or invented samples. Do not paste customer data or credentials into the chat.

## Steps

1. Read first: list the models, read the schema of any model you plan to reuse, and list registered components. Compare with the mapping.
2. Create the candidate model or models from the mapping, with the field types you chose.
3. Create 3 to 5 sample entries as drafts. Include the strange ones: rich text with embeds, a reference to another entry, a long text field, an asset, and a second locale if localization is in scope.
4. Read each entry back and check:
   - every field kept its value, and nothing was dropped or reshaped
   - for pages, both the URL and the targeting rule are set
   - how rich text was stored, and whether it renders acceptably in preview
   - whether references resolve, and to what depth
   - the stored shape of localized fields (see "Localized entries: stored shape" in `builder-gotchas.md`)
5. Record what you saw in `migration-workspace/structure-test.md` as `observed` notes with the date and setup (space, model types, tool used). Fix the mapping where it failed, then repeat for the changed parts.
6. Clean up the test models and entries, or list them so someone can.

## Using the MCP for the pilot (optional)

The same connection can write the pilot entries, which suits small and exploratory runs, and exceptions that a script handles badly.

- Keep the pilot rules from `playbook.md`: one content type, around 10 entries, a sandbox, drafts only, and a human review before anything else.
- Write each entry's URL and targeting rule together, then read it back and check both. A stored URL alone does not mean the page is served.
- An agent doing one call per entry is slow and has no built-in log. Keep your own record of what was written, when, and the source ID of each entry, in `migration-workspace/`. Check for an existing entry before retrying a create that timed out, because a retry can duplicate it.
- For large runs, the Write API from a script may be a better fit. In one real run the whole import went through the MCP (see the next section), but throughput at larger volume is untested. Before choosing, run one entry through each path in your own space and compare the stored result.

## Data shapes seen in one real run (`observed`, 2026-12-21, one space, one source, reported by the agent that ran it, not reproduced)

Values are placeholders. Check each against your own space with one entry.

- A reference field on a page-kind model:
  `{"author":{"@type":"@builder.io/core:Reference","id":"<entry-id>","model":"<model-name>"}}`
- A list of references: a list of objects, each wrapping a reference of the same shape, for example `"categories":[{"category":{"@type":"@builder.io/core:Reference","id":"<entry-id>","model":"<model-name>"}}]`.
- Rich text went into Builder's built-in Text block as HTML. Rich text from the source's node format was converted by hand: heading levels to `<h1>` to `<h6>`, paragraphs to `<p>`, bold and code marks to `<strong>` and `<code>`, and `&` escaped as `&amp;`. Embedded entries and assets did not occur in this content, so they are untested.
- Block content is written as a full component, with an `_id` on each element and values passed as props. Lists of rows went in as lists of objects, for example `rows={[{"cells":[{"value":"<v>"}]}]}`.
- An asset upload: `POST https://builder.io/api/v1/upload?name=<stable-name>` with the private key as a bearer token, the file as the raw body, and a content type taken from the source asset (not the file name). The response holds a CDN URL. Using the name as a de-dup key (search assets by name first) worked.
- Keep the source entry's ID on every migrated entry (a custom field), plus manifests of old-to-new IDs. This made recreating entries as published safe, because references could be re-mapped.

## Using the MCP for the whole import (`observed`, 2026-12-21, one space, one source, about 100 entries, reported by the agent that ran it, not reproduced)

The same MCP wrote every entry in one real run, not only the pilot. What the run did:

- **Order:** inventory, interview, mapping, structure test, model creation, assets (through the upload API, not the MCP), taxonomy and author entries, then pages and posts, then read-back, then recreate as published.
- **One entry per create call.** There was no bulk call. Entries that other entries refer to had to be created first, because references need the target ID. A manifest of old ID to new ID (a TSV file) was used to re-map references.
- **Parallel helpers:** one batch of posts per helper agent, run in parallel, with the main session spot-checking. Retries were rare, and the failures seen were parse errors, not rate limits. No rate-limit errors appeared. Per-entry cost was a few tool calls (create, then read back).
- **Model updates replace the whole field list.** Sending a partial list drops the other fields, so always send the full list.
- **Cheap checks:** reading the block source with a limit of 1 returned the total line count, which allowed comparing line counts against the draft.
- **Publishing:** published status could be set when an entry was created but not changed afterward, and the MCP had no publish tool. If your policy allows it, and the pilot has been reviewed and a person has approved, create the waves as published so no recreate pass is needed. Entries created earlier as drafts would still need a person to publish them in the editor or to be recreated. (`observed` for the behavior, one run. That it would have avoided the recreate pass is the reviewer's inference.) In the run, entries were recreated as published, with the human's explicit approval and a rule agreed first (publish only what was published in the source). The old drafts were archived by hand afterwards. The decisions were written to a running decision log, with a named signer at each gate.
- **Checked:** read-back of every page and a sample of posts, comparing line counts, published status, the URL rule, and the new reference IDs, plus a check that nothing in the source changed after the freeze date.
- **Not checked:** character-level diffs of long text on most posts, visual rendering, and the editor UI.

`unverified`, from the same run: leftover drafts at a URL may collide with the published copy until they are archived (see "Same-URL pages" in `builder-gotchas.md`), and fresh writes may not appear on a dev server for a few minutes because of caching.

## Reading back a script's pilot (optional)

If a script wrote the pilot, the MCP can check it from the outside. Ask the agent to read each pilot entry back through the MCP and compare it with the source: fields, references, rich text, the URL and its targeting rule, and the published state. A checker that did not write the content is a better check than the writer checking itself. It suits a sample, not a full run, because it is one call per entry. `unverified` as a method. It was not used this way in the real run.

## What it cannot tell you

- Throughput, rate limits, or behavior at volume.
- Whether the Write API behaves the same way. Earlier notes found the connector and the Write API differ (see `builder-gotchas.md`). Repeat one entry through your real migration path before the pilot.
- How things look to a visitor on the live site, or whether a component actually appears there. Have a person spot-check the live site after the import.
- Which entries refer to an entry (the run found no tool for listing references to one), so check what refers to an entry before archiving it.

## Limits seen in one real run (`observed`, 2026-12-21, one space, one working day, a structured CMS to Builder with the Builder MCP and Upload API. Reported by the agent that ran it and not reproduced.)

- Content creation makes drafts. The update tool could not change publish status, no publish tool was exposed, and a publish option on the source-edit tool did not publish a draft. The workaround, used only on the user's explicit instruction, was to recreate each entry as published. That leaves the old drafts behind, to be archived by hand. Decide before cutover who publishes, how, and who archives the leftovers.
- No delete or archive tool for entries, models, or assets. Clean up test objects in the Builder UI. The Write API documents a delete and an `archived` status (see `builder-gotchas.md`).
- For page-kind models, setting the URL in the entry data created the URL targeting rule automatically, and an explicitly passed URL targeting rule was rejected. Read back to confirm (see "URL targeting" in `builder-gotchas.md`).
- Writing block content through the source-edit tool failed with a parse error unless the content was wrapped as a full component (`export default function MyComponent(props) { return (<div _id="0">...</div>); }`).
- Reading drafts needed the entry id inside the query plus an include-unpublished option. Queries with `$in` or a regex on id or URL were unreliable, so read entries one by one.
- Registered components: an unfiltered list was trimmed, which led to a wrong "missing" conclusion until the list was filtered by name. A component added in code was not registered in the space until the deployed site was opened in the editor.
- The schema read did not show a model's preview URL, but the model update tool accepted one.
- The editor showed "Model Name Mismatch" on page entries because the site's layout always mounted a second content block for a different model. That was a site code problem, not a content problem. Check the layout.
- The Upload API worked with a private key as a bearer token, loaded from the environment and never printed. Uploads were de-duplicated by asset name using asset search.
- Long rich text could only be spot-checked. Read back and diff it where you can.
- `unverified`: field type coverage when creating models.
