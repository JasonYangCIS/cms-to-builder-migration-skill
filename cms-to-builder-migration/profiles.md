# Scale profiles: light, standard, large

The same process fits a one-person migration and a multi-team one if the depth changes and the safety does not. A profile chooses defaults for how deep to go. It is not a rule, and the user may override it. The five firm rules in `SKILL.md` are the same for every profile.

Evidence: `unverified`. The profiles come from design reasoning and one real run (about 100 entries, one locale, one operator), which exercised roughly the light and standard columns. Nothing here has been tested at larger scale. Where a row depends on Builder behavior, it says so. Adjust from your own answers.

## Triage: ask these first

| Question | Why it matters |
| --- | --- |
| Roughly how many content types and entries? | Effort followed the number of content types and how much they vary more than the entry count in the one run (opinion). Ask for both, and do not pick a profile from entry count alone. |
| How many people or teams will do the work, and who signs off? | More operators means concurrency, handoffs, and a shared status view. |
| How many locales and how many Builder spaces? | Each multiplies mapping, URLs, and checks. |
| Is personalization or targeting beyond URL in scope, and does the team normally integrate with a customer data platform or other personalization tool? | Targeting beyond URL needs its own pilot, and a customer data platform adds an integration dependency and an owner. Ask even if the source shows no such rules, because the team may plan to connect one. |
| Does rich text hold embeds, tables, or custom marks? | The main place fidelity is lost. |
| Does content keep changing, and can it be frozen? | Needs a freeze or a delta pass. |
| Which integrations touch content (commerce, search, webhooks, feeds)? | They react to writes. |
| Is there PII, regulated content, or a data residency rule? | Limits what may pass through a model or connector. |

These are the sizing signals in `risks.md`, plus people and compliance.

### Find out before you ask

Some answers are facts you can look up. If you already have read-only access (a source connector or API, an export in `migration-workspace/source/`, the app repo, the target space), look first, then show the user a short table: the answer, where it came from, and how sure you are. The user confirms or corrects it. This is faster and more accurate than answering from memory.

| Question | Can be looked up? | Where |
| --- | --- | --- |
| Content types and entries | Yes | Source schema and list counts |
| Locales and spaces | Yes | Source locale list, target locales and models |
| Rich text | Yes | Field types, plus one or two sampled entries |
| Targeting | Partly | Source fields that look like audience or URL rules, the app's routing, attributes already in the target |
| Integrations | Partly | Source webhooks, the app repo's code and config |
| Customer data platforms the team normally uses | Partly | The app repo's dependencies and config. Always ask the user too. |
| People, change during the run, compliance | No | Ask the user |

Rules for looking:
- Read-only, and report counts, field types, and locale codes, not entry content. Do not paste customer data into the conversation.
- Say what you counted. Drafts, archived entries, and paging can make a total wrong.
- Finding nothing is not proof. "No webhooks visible to me" is not "no webhooks". Leave that row as a question.
- The user confirms before the profile is set. You propose, they decide.

## Picking a profile

- **Light:** one operator, one locale, one space, none of the signals above, and content that can be frozen.
- **Standard:** one or two signals (each of several locales, targeting beyond URL, rich text with embeds, more than one space, a changing source, and deep integrations is a signal), or more than one person involved.
- **Large:** three or more signals, or more than one team or space, or content that cannot be frozen, or compliance rules.

When unsure, choose the larger profile. Record the choice and who made it in the decision log.

You can mix by row. For example, take the interview depth from Light and the verification from Standard. Record which rows you took from which column, and keep the firm rules in every case.

## What changes

The profile does not choose the write path. Ask the user in step 6, whatever the profile says. The Write path row below is only a default.

| | Light | Standard | Large |
| --- | --- | --- | --- |
| Interview | The core questions (marked ★ in `questionnaire.md`) | The full questionnaire | The full questionnaire, with an owner for each section (content, SEO, platform, security) |
| Gates | Every gate still exists. One person may sign several, and writes the decision down. | A named signer for each gate | Named signers, a change-control record, and a stand-in if a signer is out |
| Write path | The editor, a CSV import, or the MCP. Check built-in options first (see `builder-gotchas.md`). | The MCP or the Write API (see `migration-tool.md` if scripting), with the structure test, and one entry through your real path before the pilot | A script using the Write API, with throughput, retries, and rate limits measured in your own space first. The MCP for exploration and read-back. |
| Reading the source | An export or the source's API, read-only | An API or export with a read-only credential, and a count checked a second way | A full export with a read-only credential, saved in `source/`, counts checked two ways |
| Publishing | Drafts first, published by a person in the editor after review. The MCP has no publish tool, so see its limits in `builder-mcp.md`. | Decide the publish policy up front, and whether your tools can publish | Write the final state when creating, where the path allows it, rather than recreating drafts later, but only after the pilot is reviewed and a person approved publishing for that wave. Decide webhook handling. Plan cleanup of stray drafts. |
| Verification | Read back every entry | Read back every entry, plus a sampled diff of long and rich text | An automated comparison of source against target, written separately from the converter, plus sampled human review |
| Records | `answers.md`, `plan.md`, `decisions.md` | Plus manifests (source ID to target ID) | Plus an audit trail of every write, with the decision log reviewed at each gate |
| Rollback | A list of what you created, to remove by hand | What each wave wrote, and how to remove it | Tested on the pilot, per wave, including bulk removal where a removal path exists (the Write API documents a delete, the MCP has none), otherwise a list for removal by hand |
| People | One person | A status view anyone with a stake can check | One operator per content type or wave, handoffs written down, a status view |

Builder facts behind some cells: the `published` value can be set on create, and Write API calls trigger webhooks by default (`documented`, see `builder-gotchas.md`). Rate limits and batch endpoints are not documented, so the large column's throughput advice is `unverified`.

## Estimating effort

There are no numbers here, because there is no evidence for any. Estimate from your own pilot:

- Drivers: how many content types and how much they vary, rich text complexity, assets, references, locales, rounds of human review, time spent waiting on answers and sign-offs, and site code the app still needs.
- Method: time the pilot per entry for each content type, including review. Multiply by the entries left, then add review and gate waiting time. Estimate site code work separately. Say it is an estimate and revise it after each wave.
- In the one real run (`observed`, one operator, about 100 entries), the interview, inventory, and mapping were the slowest steps because they waited on human answers. Writes took minutes per wave. Wall-clock per phase was not recorded.

## What does not change

- The five firm rules.
- A written mapping approved by someone who read it.
- A pilot before the waves, and a review before cutover.
- A source ID on every migrated entry, and a read back after every write.
- A decision log, and the post-migration tracker.

## Switching write paths

Do not switch on a number of entries. Switch when one agent call per entry becomes the bottleneck, when you need a repeatable rerun, or when you need an audit trail. Measure one entry through each path first (see `builder-mcp.md`).
