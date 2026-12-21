# CMS to Builder migration skill

Help for planning a content migration from any CMS into Builder.io: a discovery interview, a phased plan with decision gates, checklists, risk ratings, and Builder-specific notes.

It advises. It does not require any tool, language, or pipeline, so it fits a one-person spreadsheet migration as well as a scripted one.

## How to use it

1. Fork or clone this repo.
2. Open it in the AI coding agent or assistant you use, and ask it to follow `cms-to-builder-migration/SKILL.md`. Example: "Follow cms-to-builder-migration/SKILL.md and help me plan my migration."
3. Answer the interview. Your answers and plan are saved in `migration-workspace/`, which is git-ignored so nothing sensitive is committed by accident.
4. No agent? Read the files yourself in this order: `cms-to-builder-migration/questionnaire.md`, `cms-to-builder-migration/risks.md`, `cms-to-builder-migration/playbook.md`, `cms-to-builder-migration/considerations.md`, then `cms-to-builder-migration/builder-gotchas.md`.

Do not paste credentials or customer data into a conversation with an agent.

If your agent is connected to the Builder MCP server, it can also create models and sample entries in a sandbox space, so you can test your data structure before writing a migration script. See `cms-to-builder-migration/builder-mcp.md`.

**Best results: run it from the repo of the app that renders your Builder content**, especially if that app already has Builder set up and custom components registered. The agent can then read your components, routing, and redirects and pre-fill parts of the interview, instead of asking you for them. You can still run it from this repo on its own, for example when there is no app yet. See "Running it from your app repo" below. In the first real run, starting from an app repo that already had Builder set up and 12 registered components let the agent see what was built and which data shapes the content had to map to. That is the run's own opinion from one migration, not a measurement.

## Installing it into another repo

Everything the skill needs is in the `cms-to-builder-migration/` folder. To use it in a repo that already has its own skills, copy that whole folder in as its own folder. For Claude Code, that is `.claude/skills/cms-to-builder-migration/`. Do not merge its files into a folder that already holds another skill. The entry file must stay named `SKILL.md`, because that is the name agents look for. Skills are found by folder, so it will not clash with a `SKILL.md` you already have elsewhere.

## Running it from your app repo (optional)

If you run the skill from your application's repo, the agent can read your code and pre-fill parts of the interview: your registered components, routing and redirects, locale setup, and sometimes the old CMS's content types. See `cms-to-builder-migration/code-context.md`.

- Keep this skill as its own repo and link or copy it into your app repo, so it does not drift from the maintained version. Check how your agent loads skills from another folder.
- The agent will read your code. It is told never to open `.env` or other secret files, but check your own setup before you run it on sensitive code.
- `migration-workspace/` must be git-ignored in your app repo too. Add it to that repo's `.gitignore`.
- Code shows what your app does, not what is in your Builder space. The agent will ask you to confirm anything it found.
- It is optional. The skill works without app code. In one real run, an app repo that already had Builder and registered components sped up the mapping, because existing components decided most of it (opinion, one run, not measured). Without registered components, expect to build components and make design decisions before the pilot.

## What is in it

| Path | Contents |
| --- | --- |
| `cms-to-builder-migration/SKILL.md` | The entry point an agent follows: interview, size, plan, review |
| `cms-to-builder-migration/code-context.md` | Optional: what to read from your app's code, and what the code cannot tell you |
| `cms-to-builder-migration/source-access.md` | How to read the source safely (API, MCP, export, dump, crawl) and where source data goes |
| `cms-to-builder-migration/post-migration-template.md` | A tracker for follow-up work after the migration: site code, cleanup, accepted losses, checks on the deployed site |
| `cms-to-builder-migration/builder-mcp.md` | Optional: test your data structure in a sandbox with an agent and the Builder MCP before the pilot |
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

Early draft. It has been run once on a real migration (Contentful to Builder, one working day, one operator, one space). It has not been tested in more than one agent. The Builder notes come from that run and one small sandbox space, so confirm them in yours before relying on them.

## Improving it

This repo is meant to keep changing. If something here was wrong or missing for your migration, see `AGENTS.md` for how to change it, and `docs/engagement-retro-template.md` for a short way to record what you learned. Run `scripts/check.sh` before committing, and never commit real IDs, credentials, or customer data.
