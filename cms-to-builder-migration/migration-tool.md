# Building the migration tool

When the import is large, has to be rerun, or needs an audit trail, the agent helps the user write a small program that reads the source, converts content, and writes to Builder through its write API. This note says what that program needs to do. It does not say how to build it. The user chooses the language, runtime, and where it runs. For a small run, writing entries through the Builder MCP can be enough (one real run of about 100 entries did that), and this phase can be skipped. Choose by what is the bottleneck, not by a number of entries (see `profiles.md`).

Evidence: `unverified`. These properties come from design reasoning and from the failure points seen in one real run, which wrote through the Builder MCP and not through a script. No run of this skill has used the write API at volume. Builder facts (create versus replace, `published`, webhooks, missing rate limits) are in `builder-gotchas.md`.

## Decide with the user first

Ask, and record the answers in `migration-workspace/decisions.md`:

- What language and runtime does the team already know and maintain? Do not pick one for them. If they have no preference, suggest what their team already uses.
- Where will it run: a laptop, a CI job, a server? That sets how the key is stored and how logs are kept.
- Which key will it use? Builder private keys are created by space admins and grant write access to the space (`documented`, see `builder-gotchas.md`), and no scoping to a model is documented. A key scoped only to uploads may not allow content writes (`unverified`). Make a key for this task, store it where only the run can read it, and revoke it at the end.
- Who owns the program after the migration, and does it get kept or thrown away?
- Does a built-in option already cover this (see "Check Builder's built-in options before scripting" in `builder-gotchas.md`)? A small, flat migration may need no program at all.

## What the program should do

Each row is a property. Choose how to get it.

| Property | Why | Ways to get it |
| --- | --- | --- |
| It can run on a chosen sample, not only on everything. | The pilot is this program run on a deliberate sample, so it proves the real path. | A list of source IDs or a limit option. Pick one entry of each kind (a reference, a table or callout, an asset, a published entry) plus the strangest real entries |
| It does not write unless told to. The default is a dry run that reports what it would do. | Rule 1. A rerun or a typo should not change the target. | A flag, an environment setting, or a separate command |
| Every migrated entry carries its source ID. | Reruns can find the entry instead of creating another, and verification can match source to target. | A custom field on the model |
| It records source ID to target ID for each entry, and the status (done, failed, skipped). | Resume after a crash, re-map references, and answer "what was written". | A manifest file, a table, or a database |
| Before creating, it checks whether the entry exists. After a timed-out create, it looks up before retrying. | A repeated create makes a new entry each time (`builder-gotchas.md`). | The manifest first. As a second check, query the source-ID custom field through the Content API (see `builder-gotchas.md`). It reads published entries, so it may miss drafts, and it can lag behind the cache |
| Entries that others refer to are written first. | A reference needs the target ID. | Order by dependency, then re-map references from the manifest |
| Retries use backoff and a cap, and failures are grouped by cause. | No rate limits are documented, so you find them by hitting them. | A retry library or a small loop |
| Throughput is measured in your own space before the waves. | Do not trust a number from someone else's space. | Time the pilot, then extrapolate and say it is an estimate |
| Conversion is code, tested on real strange samples, not done by a model retyping content. | A model copying long text can change it silently. Code gives the same output on every run. | Unit tests on the worst few percent of entries, including rich text, tables, and embeds |
| The final state (draft or published) is set deliberately when the entry is created. | Recreating entries later leaves drafts to clean up. Rule 1 still needs a human decision on what goes live. | A per-entry or per-wave setting that a person approved. Write the pilot as drafts. Write a later wave as published only after the pilot is reviewed and a person approved publishing for that wave |
| Webhook behavior is decided up front. | Writes trigger webhooks by default (`builder-gotchas.md`), which can fire rebuilds and indexing for every entry. | Suppress, throttle, or accept it, and tell the owners. The suppress option is in `builder-gotchas.md` |
| Every write is logged: time, source ID, target ID, outcome. | Audit, debugging, and rollback. | A structured log file. It must not contain the key or customer data you should not keep, and manifest notes stay short and free of content |
| The key is read from the environment or a secret store, scoped to the task, and never printed or committed. | Rules 4 and 5. | An environment variable, a secret manager, or a short-lived key |
| Assets are uploaded once, de-duplicated, and their URLs rewritten wherever they appear, including inside rich text. | Duplicate and broken assets are common. | A name or hash as the de-dup key, and a rewrite pass |
| Internal links, citation URLs, and asset URLs inside content are rewritten from a table of old to new values, applied during conversion. Anything unmatched is reported. | Old paths break silently, and they appear inside rich text as well as fields. | A replacements file built from the manifest, and a report of links that matched nothing |
| Verification is separate from the writer. It reads both sides and compares text, fields, references, URLs, and targeting rules. | Whatever wrote the content is the worst thing to check it. | A second script, a second agent, or a mix with a human sample |
| Rollback is possible: it can list what a run created and remove or archive it with a human decision. | A bad wave must be backed out. | The log plus a removal command that needs a flag the user supplies. The Write API documents a delete and an `archived` status (`builder-gotchas.md`). The MCP has no delete tool, so removal there is by hand in the editor. Say which applies in `plan.md`, because that is the rollback story |

## Order of work

1. Agree the language, runtime, and owner (above). Write that down.
2. Build the reader and converter first, with no writes. Run them on the strangest real samples and review the output with the user.
3. Add the writer in dry-run mode. Read the plan it prints with the user.
4. Write one entry through the real path and read it back, including its URL and targeting rule. Compare with the structure test if you ran one.
5. Run the pilot through this program on the chosen sample, not a different path. A mocked or different path can pass while the real writes are wrong. Then verify it separately: a person reviews the entries in the editor (see "Pilot review" in `considerations.md`), and if your agent has the Builder MCP, it can read the pilot entries back and compare them with the source (see `builder-mcp.md`).
6. Only after the pilot is reviewed, run the waves with a review between them.

## What the agent should not do

- Choose the language or framework for the user.
- Run a write without the user having seen the dry-run output for that run.
- Read, print, or log the key, or ask the user to paste it into the conversation.
- Publish, archive, or delete in the target without an explicit human decision.
- Treat "the script finished" as "the migration is correct". Verification is a separate step.

## Running it without exposing the key

The agent builds the program and runs it in dry-run mode. For a real write run, the default is that the user runs the command themselves. The other acceptable way is that the user approves the exact command in the conversation and the key reaches the process only through the environment, never through the agent's context, files it reads, or output it prints. If neither is possible, stop and say so. The agent never reads the key file, prints the key, or runs a command that echoes the environment. A write flag is not the approval: the user's action is. (`unverified`: design reasoning, untested.)

## After the run

Tell the user where the program, manifest, and logs live, who owns them, and whether to keep or delete them. Revoke the key. Put any follow-up in `migration-workspace/post-migration.md`.
