# CMS to Builder migration skill

Plan and run a content migration from any CMS into Builder.io with your agent: interview, sizing, phased plan with gates, pilot, import, and checks.

It advises. It does not require any tool, language, or pipeline.

## What you get

Saved in `migration-workspace/` (git-ignored):

- **A size and profile:** light, standard, or large, from what the agent looked up and you confirmed.
- **Interview answers:** content types, locales, targeting and any customer data platform, rich text, integrations, SEO and URLs, access, compliance. Each has an owner and a status.
- **Rated risks and a phased plan:** a decision gate and a named signer for each phase.
- **A mapping you approved and a pilot with a rollback story,** before anything goes live.
- **An import path:** a migration script against Builder's write API in the language you pick, or the Builder MCP for a small run.
- **Checklists, Builder-specific notes, a decision log, and a closing summary** of what moved, what did not, and how it was checked.

## Setup

1. Copy the `cms-to-builder-migration/` folder into your app repo (for Claude Code, `.claude/skills/cms-to-builder-migration/`), or fork this repo. Keep the folder whole.
2. If you can, run it from the repo of the app that renders your Builder content, so the agent can read your components and routing and pre-fill answers. Running from this repo alone also works.
3. Add `migration-workspace/` to your `.gitignore`.
4. Tell your agent: "Follow cms-to-builder-migration/SKILL.md and walk me through my migration."

Do not paste credentials or customer data into the conversation. The agent is told never to open `.env` or other secret files.

No agent? Read the files in `cms-to-builder-migration/` in this order: `profiles.md`, `questionnaire.md`, `risks.md`, `playbook.md`, `migration-tool.md`, `considerations.md`, `builder-gotchas.md`.

## Firm rules

1. Nothing is published, archived, overwritten, or deleted in the target without an explicit human decision. The source is read-only.
2. The mapping is approved by a person who has read it.
3. Nothing goes live to visitors until a pilot has been reviewed and there is a rollback story.
4. Credentials are scoped, and revoked when done.
5. Never read or print secrets, and never ask the user to paste credentials or customer data into the conversation. Refer to credentials by name only.

Everything else is a recommendation.

## Status

Version 0.2.0, an early draft. It has been run once on a real migration (Contentful to Builder, about 100 entries, one operator, one space) and in one agent. See the known gaps in `AGENTS.md`, and confirm the Builder notes in your own space.

## Improving it

See `AGENTS.md` to change it and `docs/engagement-retro-template.md` to record what you learned. Run `scripts/check.sh` before committing, and never commit real IDs, credentials, or customer data.
