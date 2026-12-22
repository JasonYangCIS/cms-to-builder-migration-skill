# CMS to Builder migration skill

Help for planning a content migration from any CMS into Builder.io: a discovery interview, a phased plan with decision gates, checklists, risk ratings, and Builder-specific notes.

It advises. It does not require any tool, language, or pipeline.

## What you get

By the end of a session you should have covered, and saved in `migration-workspace/`:

- **Size and profile:** a light, standard, or large profile, chosen from what the agent could look up and what you confirmed (`profiles.md`).
- **Answers to the discovery interview:** content types, locales, targeting and any customer data platform, rich text, integrations, SEO and URLs, access, and compliance, each with an owner and a status (`answers.md`).
- **Risks:** the top risks, rated and explained in plain words.
- **A phased plan:** phases, a decision gate for each, and a named person who signs it (`plan.md`). If you will script the import against Builder's write API, the plan includes a phase for building that tool, in the language you choose (`migration-tool.md`).
- **A reviewed mapping and a pilot plan:** a content mapping you have read and approved, and a small pilot with a rollback story before anything goes live.
- **Checklists:** pre-pilot and pre-cutover checks, with anything that has no owner raised.
- **Builder-specific notes:** the behaviors most likely to surprise you.
- **A decision log, a follow-up tracker, and a closing summary:** why you chose what you chose, the work that remains after the skill finishes, and a short report of what moved, what did not, and how it was checked (`decisions.md`, `post-migration.md`, `summary.md`).

What to expect:

- It plans and advises. After the interview and plan, the import is written one of two ways, chosen by size, with your approval at each gate. For volume, reruns, or an audit trail, your agent writes a migration script against Builder's write API in the language you pick (`migration-tool.md`, `unverified` at volume). For a small run, your agent can write entries through the Builder MCP, which is what one real run of about 100 entries did (`builder-mcp.md`). Either way, the MCP can also test your data structure in a sandbox first.
- It saves files only inside `migration-workspace/`, which is git-ignored (it offers to add that to `.gitignore` if needed). It asks before anything is published, archived, overwritten, or deleted in your Builder space.
- It asks first and fills in what it can look up from your source, app repo, or space, and you confirm. Do not paste credentials or customer data into the conversation.
- No agent? Read the files yourself in this order: `profiles.md`, `questionnaire.md`, `risks.md`, `playbook.md`, `migration-tool.md`, `considerations.md`, `builder-gotchas.md`, all in `cms-to-builder-migration/`.

## Setup

1. Fork or clone this repo, or copy the `cms-to-builder-migration/` folder into your app repo (for Claude Code, `.claude/skills/cms-to-builder-migration/`). Keep the folder whole and the entry file named `SKILL.md`.
2. Run it from the repo of the app that renders your Builder content if you can, especially one that already has Builder and custom components registered. The agent can then read your components, routing, and redirects and pre-fill parts of the interview (`code-context.md`). In the first real run, this sped up the mapping, because existing components decided most of it (opinion, one run, not measured). Without registered components, expect to build some before the pilot. Running from this repo alone also works.
3. Add `migration-workspace/` to your app repo's `.gitignore`. The agent will check.
4. Tell your agent: "Follow cms-to-builder-migration/SKILL.md and help me plan my migration."

The agent is told never to open `.env` or other secret files. Check your own setup before running it on sensitive code.

## What is in it

| Path | Contents |
| --- | --- |
| `cms-to-builder-migration/SKILL.md` | The entry point an agent follows: interview, size, plan, review |
| `cms-to-builder-migration/code-context.md` | Optional: what to read from your app's code, and what the code cannot tell you |
| `cms-to-builder-migration/source-access.md` | How to read the source safely (API, MCP, export, dump, crawl) and where source data goes |
| `cms-to-builder-migration/post-migration-template.md` | A tracker for follow-up work after the migration: site code, cleanup, accepted losses, checks on the deployed site |
| `cms-to-builder-migration/workspace-templates.md` | Layouts for the files the agent saves: answers, plan, decisions, manifest, summary |
| `cms-to-builder-migration/guardrails.md` | Ways to enforce the five firm rules in tooling, and how to test that they hold |
| `cms-to-builder-migration/migration-tool.md` | What a migration script should do (dry run, source IDs, manifest, verification, rollback), without choosing a language |
| `cms-to-builder-migration/builder-mcp.md` | Optional: using an agent and the Builder MCP to test your data structure, and notes from one run that used it for the whole import |
| `cms-to-builder-migration/profiles.md` | Light, standard, and large profiles: how deep to go, chosen by sizing signals. The safety rules do not change |
| `cms-to-builder-migration/questionnaire.md` | Discovery questions, with why each matters and the decision it needs |
| `cms-to-builder-migration/playbook.md` | Phases, gates, and the properties each phase should have |
| `cms-to-builder-migration/considerations.md` | Checklists by area |
| `cms-to-builder-migration/risks.md` | Risk ratings, sizing signals, decision log |
| `cms-to-builder-migration/builder-gotchas.md` | Builder-specific notes, labeled as observations |
| `AGENTS.md` | Guide for anyone improving this repo |
| `docs/` | Decisions, open questions, and a template for sharing what you learned |
| `scripts/check.sh` | Scan for stray identifiers and secrets before you commit |

## Firm rules

1. Nothing is published, archived, overwritten, or deleted in the target without an explicit human decision. The source is read-only.
2. The mapping is approved by a person who has read it.
3. Nothing goes live to visitors until a pilot has been reviewed and there is a rollback story.
4. Credentials are scoped, and revoked when done.
5. Never read or print secrets, and never ask the user to paste credentials or customer data into the conversation. Refer to credentials by name only.

Everything else is a recommendation. You can choose differently if you understand why.

## Status

Version 0.1.0, an early draft: before 1.0, anything may change between minor versions (see `CHANGELOG.md`). It has been run once on a real migration (Contentful to Builder, one working day, one operator, one space). It has not been tested in more than one agent. See `docs/open-questions.md` for what is still unproven. The Builder notes come from that run and one small sandbox space, so confirm them in yours before relying on them.

## Improving it

This repo is meant to keep changing. If something here was wrong or missing for your migration, see `AGENTS.md` for how to change it, and `docs/engagement-retro-template.md` for a short way to record what you learned. Run `scripts/check.sh` before committing, and never commit real IDs, credentials, or customer data.
