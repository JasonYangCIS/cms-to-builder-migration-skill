# Builder-specific notes

These apply when the target is Builder.io. Notes labeled `observed` come from a small sandbox space and are not guarantees. The date and exact setup of that testing were not recorded (date and setup not recorded), so treat those notes as weaker evidence than a dated observation, and re-test them in your own space. See the unverified notes below and the known gaps in `AGENTS.md`. Notes labeled `documented` link to Builder's docs, read 2026-12-21. Docs change, so check the link. Either way, confirm in your own space with a one-entry test before relying on a note.

Not every unknown is open. Where the docs are silent, this file says so. Silent is not the same as safe.

## URL targeting is separate from the URL field

- A page carries a URL in its data and, separately, a targeting rule (a `urlPath is <url>` rule in `query`).
- In testing, a page created through the Write API without a `query` rule had an empty rule list, so it had no URL targeting.
- An update that sent only the URL field was ignored by the Write API. Sending the URL field and the `query` rule together changed both.
- Through the content connector, updating only the URL field changed that field and left the targeting rule unchanged. Setting the targeting rule needs the separate `targeting` input.
- A later run (`observed`, 2026-12-21, one space, Builder MCP, page-kind model, reported not reproduced) found the opposite on create: setting the URL in the entry data created the targeting rule automatically, and passing a URL targeting rule explicitly was rejected. The two notes may reflect different tools, model kinds, or versions. Test which applies to your path.
- Practical rule: on the MCP, set the URL in the entry data and let it create the rule, because an explicit rule was rejected there. On the Write API (`unverified`, since the docs show `query` only in the create example), send the URL in data and the `query` rule together on create. On either path, read the entry back and check both.
- Verification should check the targeting rule, not only the stored URL, so a page that would not be served is caught.

## Same-URL pages

- More than one entry can share a URL. `documented` (read 2026-12-21): an entry is served only if it is published, any schedule includes the current time, and its targeting is met. If more than one published entry meets those, Builder serves the one higher in the Content list. Priority is the list's default sort order, and a custom sort you apply to view the list does not change it. Two published entries with identical targeting and scheduling resolve to the first in the list. ([scheduling](https://www.builder.io/c/docs/scheduling), [managing content](https://www.builder.io/c/docs/managing-content))
- Changing priority is described as a drag-and-drop in the default list view, and needs the "Reprioritize content" permission. The docs do not mention any way to set it through the Write API or the MCP, or where an entry created through the API lands in the list. `unverified`: test where an API-created entry lands before relying on order. Choosing the winner by archiving the other entry is explicit and does not depend on order, but needs a human decision (firm rule 1).
- Drafts are not served, so a draft at an existing URL does not change the live site. This is implied, not stated: the docs say only that an entry "must be published", and never use the word draft. (`unverified`: confirm in your space before relying on it for cutover.)
- Before publishing a page that shares a URL, choose the winner: archive the old page, or set targeting or priority. Archiving changes live content, so it needs an explicit human decision (firm rule 1).
- A real run (`observed`, 2026-12-21, reported not reproduced) recreated entries as published because the tools could not publish a draft. That left old drafts at the same URL until they were archived by hand. No same-URL collision occurred, because an existing published page was checked first.
- Decide a collision policy up front (block, allow drafts at the same URL, or rename). Two different source entries should not both be created at one URL by accident.

## Content connector versus the Write API

The older notes in this file say "content connector": an agent-driven connector with one call per entry. It may be the same as the Builder MCP or an earlier tool, and the original notes do not say (`unverified`). Treat the MCP as the connector path when you compare, and test one entry.

| Factor | Content connector | Write API |
| --- | --- | --- |
| Auth | Signs in as a user | A private key for the space |
| Driver | An agent, one call per entry | A script or any HTTP client |
| Volume | Good for pilots and exceptions. Throughput at scale is untested. | Better suited to bulk. You handle retries, rate limits, and logging. |
| Setting targeting | Separate `targeting` input | Send `query` with the update or create |
| Editing blocks | Metadata updates reject structural block edits. Blocks use separate source-edit tools. | A full block tree was accepted in an update |
| Publishing | A separate step needing explicit confirmation | Whatever the request says. You enforce draft-only yourself. |
| Guardrails | Some built in | None. The rules are yours to enforce |
| Audit trail | Not in your own logs unless you add it | Whatever you log |

- Small or exploratory work and exceptions fit the connector. Large or repeatable runs fit the API. Mixing them is common.
- Whichever is used, read back and check both the URL and the targeting rule.
- Test one entry on each path in your own space. Rate limits, throughput, and field coverage (assets, references) are not established here.

## Other things to confirm in the space

- Which page, section, data, and symbol models and registered components exist. Registering a component makes it appear in the Visual Editor, and the editor loads your site at the preview URL (`documented` from docs snippets, [register components](https://www.builder.io/c/docs/custom-components-setup), [preview URL](https://www.builder.io/c/docs/guides/preview-url)). That fits the real run, where a component added in code showed in the space only after the deployed site was opened in the editor. Open the site in the editor once after deploying new components.
- Whether localization is enabled.
- Which custom targeting attributes exist. They are created in Space Settings, applied to content in the editor, and passed from your code (`documented`, [custom targeting attributes](https://www.builder.io/c/docs/custom-targeting-attributes)). The docs read do not say whether they can be created programmatically.
- Whether the page model has fields for SEO data (canonical, Open Graph, noindex). Custom fields can be added to any kind of model, including page models (`documented`, [custom fields](https://www.builder.io/c/docs/custom-fields)), and the real run added SEO fields to its page model (`observed`, 2026-12-21, one space). The sandbox page model tested earlier had only title and description, so add the fields you need.
- Preview URLs shown by tools may be stale. Do not rely on them.

## Check Builder's built-in options before scripting

- `documented`: Builder Agent in the Content UI has an `import-records` skill that imports a CSV into an existing model, maps columns to fields, shows the first five rows for review, and asks for approval. It creates content as a draft unless told to publish. The docs name only CSV and state no row or file limit. Page creation from a sitemap, CSV, or URL (`scaffold-site`) asks for approval five pages at a time. ([docs](https://www.builder.io/c/docs/builder-agent-for-content))
- Implication: a small, flat migration (for example blog posts exported to CSV) may need no scripting. It does not cover rich text conversion, references, assets, or locales, because the docs do not say it does. Test it on a few rows.
- `documented`: an entry can be copied to another space in the same organization from the entry's menu ("Copy to another space"). Assets are not copied. Download them and re-upload with the Upload API. Duplicating a whole space is Enterprise only. Moving between organizations goes through Builder Support. The page does not say whether drafts, published versions, references, or symbols come along, and describes no API for copying entries. ([docs](https://www.builder.io/c/docs/move-content-or-spaces))

## Write API (documented)

Source: [Write API](https://www.builder.io/c/docs/write-api), [Upload API](https://www.builder.io/c/docs/upload-api), [Private API keys](https://www.builder.io/c/docs/using-your-api-key).

- Auth is a private key sent as a bearer token. Only space admins can create one, and it grants write access to the space. Keep it server-side.
- `POST` creates an entry each time it is called, so a retried POST can create a duplicate. `PUT` creates or replaces the whole entry, and unspecified properties are deleted. `PATCH` updates only the fields sent.
- `published` can be `draft`, `published`, or `archived`. The default when it is omitted is not stated, so always set it.
- By default every Write API operation triggers webhooks. `?triggerWebhooks=false` suppresses them. A bulk migration can therefore fire rebuilds, search indexing, or notifications for every entry unless you decide this up front.
- The `query` targeting rule appears only in the create example. The docs do not say whether PATCH or PUT accept it or replace it. They also do not mention a `data.url` field. This is consistent with the observed behavior above, but the docs do not explain it. Keep testing both together.
- No rate limits and no batch endpoint are documented. One entry per request. Plan for retries and measure throughput in your own space.
- Assets: `POST /api/v1/upload` takes the raw file, under 100 MB, with optional name, alt text, title, and folder. It returns a CDN URL. The docs give no list of file types or request limits. The docs' URL-upload snippet looks broken, so test it rather than copying it.
- The Admin API (GraphQL) is for spaces, models, folders, assets, and users. Its overview lists no operation for content entries.

## Rich text (`observed`, 2026-12-21, one space, one source, reported not reproduced)

- Rich text went into Builder's built-in Text block as HTML. Conversion was done by hand in the run: headings, paragraphs, and bold and code marks to HTML tags, with `&` escaped. Do it in tested code, not by retyping (see `migration-tool.md`).
- Tables, callouts, and calls to action became registered components, so the components must exist before the pilot.
- Embedded entries and embedded assets did not occur, so they are untested. Internal links need rewriting to new paths.
- Long text could only be spot-checked. Read it back and diff it where you can. Data shapes are in `builder-mcp.md`.

## Write API: where to look

The facts below were read on 2026-12-21 and are `documented`. Follow the links for the full request and response shapes, which this file does not copy.

- [Write API](https://www.builder.io/c/docs/write-api): create with `POST https://builder.io/api/v1/write/<model>`, and replace (`PUT`), update (`PATCH`), and delete (`DELETE`) with `https://builder.io/api/v1/write/<model>/<entry-id>`. The body takes properties such as `name`, `published` (`draft`, `published`, or `archived`), optional `query` (targeting), and `data`. The page does not say which fields are required or list the `query` operators. `data.blocks` applies to page and section models, not data models. `PUT` "creates or replaces", and creates the resource if it does not exist. `triggerWebhooks=false` suppresses webhooks. The page states no rate limits and no batch endpoint. Schema types are linked from the page.
- [Upload API](https://www.builder.io/c/docs/upload-api): `POST https://builder.io/api/v1/upload` with a private key, under 100 MB, with optional `name`, `altText`, `title`, `folder`, and `url` parameters. It returns a CDN URL. The docs give no full list of allowed file types.
- [Content API](https://www.builder.io/c/docs/content-api): reads from `https://cdn.builder.io/api/v3/content/<model>`. Filter by a custom field with `query.data.<field>=<value>`. `limit` defaults to 30 and has a maximum of 100, with `offset` for paging. `enrich=true` loads references, with a maximum `enrichLevel` of 4. Reads can be served from a CDN cache (`cachebust` forces fresh data). The page does not say how to include drafts.
- [Private API keys](https://www.builder.io/c/docs/using-your-api-key#private-keys), [models](https://www.builder.io/c/docs/models-intro), and [custom fields](https://www.builder.io/c/docs/custom-fields).
- The Write API is separate from the [Admin API](https://www.builder.io/c/docs/admin-graphql-api), which handles models.

## References, models, and localization (documented)

- References and symbols load only when `enrich` is requested. Some read calls enrich by default and the list calls need it set. The docs give two different depth limits (three nested layers in one place, a maximum `enrichLevel` of 4 in another), so test the depth you need. The docs do not show how an unenriched reference is stored. ([docs](https://www.builder.io/c/docs/enrich))
- Page models require a URL. Section models make it optional. Data models hold structured data with no visual editing of the layout. ([page models](https://www.builder.io/c/docs/models-pages), [section models](https://www.builder.io/c/docs/models-sections), [data models](https://www.builder.io/c/docs/models-data))
- Localization is a plan feature (Pro and Enterprise per the docs), so check the space's plan. There are four approaches: inline (per field), whole entry, localized data models, and translation-provider integrations. ([intro](https://www.builder.io/c/docs/localization-intro))
  - Inline: mark a field as localized and give a value per locale. Fits identical structure across locales. Deleting a block removes it from every locale.
  - Whole entry: one entry per locale, targeted with a Locale target. Fits structure that differs. There is no default entry, so a locale with no matching entry receives nothing. ([inline](https://www.builder.io/c/docs/localization-inline), [whole entry](https://www.builder.io/c/docs/localization-whole-entry))
  - The docs read do not show the JSON shape of localized fields. Shapes seen in two example entries are in "Localized entries: stored shape" below. Still read one of your own back before designing the mapping.
- Priority between entries at the same URL, and scheduled content, are covered in "Same-URL pages" above.

## Localized entries: stored shape (`observed`, 2026-12-21, one demo space, two example pages read through the Content API, supplied by a maintainer)

These are read-backs of entries someone built in the editor, one per approach. How to write them through the Write API or the MCP is not tested. Values below are placeholders.

Inline (field-level) localization, one entry:

- A localized field holds an object, not a plain value: `{"@type":"@builder.io/core:LocalizedValue","Default":"<text>","<locale>":"<text>"}`. The default locale is the key `Default`, and the others use the locale code, for example `es-MX` and `es-ES`.
- It applies to model fields (`data.title`) and to component inputs inside blocks (`component.options.headline`, `copy`, a button label, and also an image URL).
- Inputs that are not localized stay plain values (for example a link URL).
- A locale can be missing from the object (an image had `Default` and one locale only). What visitors of the missing locale get is `unverified`.
- The editor also wrote metadata on each block: `meta.localizedTextInputs` lists the localized input names, and `meta["transformed.<input>"]` is `"localized"`. Whether you must write these when creating entries through an API is `unverified`.

Whole-entry localization, one entry per locale:

- The localized copy is a separate entry of the same model at the same URL. Its `query` has two rules: `{"@type":"@builder.io/core:Query","property":"urlPath","operator":"is","value":"<url>"}` and `{"@type":"@builder.io/core:Query","property":"locale","operator":"is","value":["<locale>"]}`. The locale value is a list of codes.
- Its text inputs are plain strings in that locale, and its blocks can differ from the other entries.
- The entry for the default locale had only the `urlPath` rule, with no locale rule. A visitor in the other locale matches both entries at that URL, so same-URL priority applies (see above). Whether the locale-specific entry must sit above the other one, and what the entry without a locale rule serves, is `unverified`. Test with two entries before you write the waves.

For a migration: map a source that stores locales per field to inline localized values, and a source that stores a whole page per locale to whole entries with a `locale` rule next to the `urlPath` rule. Use the locale codes that the space lists. The locale list in the Builder MCP (`list_locales`) is one way to read them.

## Still unverified (test in your own space)

Nobody has answered these, and the docs read do not. Each is a one-entry test in a sandbox. Record the result as an `observed` note with the date and setup.

- Write API: what `published` defaults to when omitted, whether `PATCH` merges or replaces `data` and accepts `query` or `published`, and whether the entry ID you give to `PUT` is kept. The docs say `PUT` creates a missing resource, so a chosen ID could give safe reruns. Test it.
- URL and targeting on each path: create and update with and without `query`, and read back. The older `observed` notes above have no date or setup, so re-test them too.
- Same-URL priority: where an entry created through the Write API or the MCP lands in the Content list, and whether priority is per URL, per model, or per folder.
- Throughput, rate limits, and webhooks at volume. No limits and no batch endpoint are documented. A bulk run can fire rebuilds and indexing for every entry.
- Localized fields: how to write the shapes above through the Write API or the MCP, what a missing locale key serves, whether the editor's `localizedTextInputs` metadata is required, and which entry wins when a locale-specific entry and one with no locale rule share a URL.
- Rich text with embedded entries or assets, and field coverage for assets and references on each path.
- Whether custom targeting attributes can be created programmatically. They are created in Space Settings (`documented`).
- Whether there is a supported way to publish, archive, delete, or change status after create. See the limits in `builder-mcp.md`.
