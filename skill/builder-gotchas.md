# Builder-specific notes

These apply when the target is Builder.io. Each note is an observation from a small sandbox space, not a documented guarantee. Confirm in the customer's own space with a one-entry test before relying on it.

## URL targeting is separate from the URL field

- A page carries a URL in its data and, separately, a targeting rule (a `urlPath is <url>` rule in `query`).
- In testing, a page created through the Write API without a `query` rule had an empty rule list, so it had no URL targeting.
- An update that sent only the URL field was ignored by the Write API. Sending the URL field and the `query` rule together changed both.
- Through the content connector, updating only the URL field changed that field and left the targeting rule unchanged. Setting the targeting rule needs the separate `targeting` input.
- Practical rule: set both, then read the entry back and check both.
- Verification should check the targeting rule, not only the stored URL, so a page that would not be served is caught.

## Same-URL pages

- More than one entry can share a URL. Builder decides which one serves by targeting and priority.
- Drafts are not served, so a draft at an existing URL does not change the live site.
- Before publishing a page that shares a URL, choose the winner: archive the old page, or set targeting or priority.
- Unverified: how Builder breaks ties between two published pages with identical targeting. Test it.
- Decide a collision policy up front (block, allow drafts at the same URL, or rename). Two different source entries should not both be created at one URL by accident.

## Content connector versus the Write API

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
- Whichever is used, write both the URL and the targeting rule, and read back to confirm.
- Test one entry on each path in the customer's space. Rate limits, throughput, and field coverage (assets, references) are not established here.

## Other things to confirm in the space

- Which page, section, data, and symbol models and registered components exist.
- Whether localization is enabled.
- Which custom targeting attributes exist.
- Whether the page model has fields for SEO data (canonical, Open Graph, noindex). In the sandbox tested it had only title and description.
- Preview URLs shown by tools may be stale. Do not rely on them.
