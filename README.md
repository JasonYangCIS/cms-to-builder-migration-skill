# CMS to Builder migration skill

Advice for migrating content from any CMS into Builder.io: a discovery interview, a phased plan with gates, checklists, risk ratings, and Builder-specific notes.

It advises. It does not require any tool, language, or pipeline.

## Layout

| Path | Contents |
| --- | --- |
| `skill/SKILL.md` | The entry point an agent follows: interview, size, plan, review |
| `skill/questionnaire.md` | Discovery questions, with why each matters and the decision it needs |
| `skill/playbook.md` | Phases, gates, and the properties each phase should have |
| `skill/considerations.md` | Checklists by area |
| `skill/risks.md` | Risk ratings, sizing signals, decision log |
| `skill/builder-gotchas.md` | Builder-specific notes (labeled as observations) |
| `docs/` | Background and decisions |
| `examples/` | Worked examples. Keep them scrubbed of real identifiers |
| `scripts/check.sh` | Pre-commit scan for stray identifiers and secrets |

## Firm rules

1. Nothing is published without an explicit human decision.
2. The mapping is approved by a person who has read it.
3. Production is not touched until a pilot is reviewed and there is a rollback story.
4. Credentials are scoped, and revoked when done.

Everything else is a recommendation.

## Status

First draft, ported from internal notes. Not yet tested with a second agent or on a real customer engagement. The Builder notes come from one sandbox space.

## Before committing

Run `scripts/check.sh`. Do not add customer data, real space or entry IDs, credentials, or personal details.
