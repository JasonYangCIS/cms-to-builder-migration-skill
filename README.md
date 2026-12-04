# CMS to Builder migration skill

Help for planning a content migration from any CMS into Builder.io: a discovery interview, a phased plan with decision gates, checklists, risk ratings, and Builder-specific notes.

It advises. It does not require any tool, language, or pipeline, so it fits a one-person spreadsheet migration as well as a scripted one.

## How to use it

1. Fork or clone this repo.
2. Open it in the AI coding agent or assistant you use, and ask it to follow `skill/SKILL.md`. Example: "Follow skill/SKILL.md and help me plan my migration."
3. Answer the interview. Your answers and plan are saved in `migration-workspace/`, which is git-ignored so nothing sensitive is committed by accident.
4. No agent? Read the files yourself in this order: `skill/questionnaire.md`, `skill/risks.md`, `skill/playbook.md`, `skill/considerations.md`, then `skill/builder-gotchas.md`.

Do not paste credentials or customer data into a conversation with an agent.

## What is in it

| Path | Contents |
| --- | --- |
| `skill/SKILL.md` | The entry point an agent follows: interview, size, plan, review |
| `skill/questionnaire.md` | Discovery questions, with why each matters and the decision it needs |
| `skill/playbook.md` | Phases, gates, and the properties each phase should have |
| `skill/considerations.md` | Checklists by area |
| `skill/risks.md` | Risk ratings, sizing signals, decision log |
| `skill/builder-gotchas.md` | Builder-specific notes, labeled as observations |
| `AGENTS.md` | Guide for anyone improving this repo |
| `docs/` | Decisions, open questions, and a template for sharing what you learned |
| `scripts/check.sh` | Scan for stray identifiers and secrets before you commit |

## Firm rules

1. Nothing is published without an explicit human decision.
2. The mapping is approved by a person who has read it.
3. Production is not touched until a pilot is reviewed and there is a rollback story.
4. Credentials are scoped, and revoked when done.

Everything else is a recommendation. You can choose differently if you understand why.

## Status

First draft. It has not been tested in more than one agent or on a real migration. The Builder notes come from one small sandbox space, so confirm them in yours before relying on them.

## Improving it

This repo is meant to keep changing. If something here was wrong or missing for your migration, see `AGENTS.md` for how to change it, and `docs/engagement-retro-template.md` for a short way to record what you learned. Run `scripts/check.sh` before committing, and never commit real IDs, credentials, or customer data.
