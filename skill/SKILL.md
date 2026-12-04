---
name: cms-to-builder-migration
description: Guide a migration of content from any CMS into Builder.io. Interviews the customer, sizes the work, flags risks, and produces a tailored plan with decision gates. Use when someone plans, scopes, or reviews a CMS to Builder migration.
---

# CMS to Builder migration guide

This skill advises. It does not require any particular tool, language, or pipeline. Use whatever the customer already has: scripts, a connector, an agent, a spreadsheet, or manual work.

## What to do

1. Read `questionnaire.md` and interview the customer. Ask a section at a time. Record each answer, an owner, and whether it is answered, blocked, or not applicable. Do not guess answers.
2. Use the answers to size the work with `risks.md`, and note the main risks.
3. Produce a plan from `playbook.md`: the phases, a gate for each, and a named person who signs each gate.
4. Walk `considerations.md` before the pilot and again before cutover. Raise anything unowned.
5. If the target is Builder, apply `builder-gotchas.md`. These are Builder-specific and are labeled as such.
6. Keep every decision in the decision log in `risks.md`.

## Firm rules (safety, not method)

These are the only musts. Everything else in this skill is a recommendation with a reason, and the customer may choose differently if they understand why.

1. Nothing is published without an explicit human decision.
2. The content mapping is approved by a person who has read it.
3. Production is not touched until a pilot has been reviewed and there is a rollback story.
4. Credentials are scoped to the task, and revoked when it is done.

If the environment cannot enforce these rules, say so, and ask the operator to enforce them in tooling.

## How to give advice

- State the goal first, then list ways to reach it. Do not prescribe a mechanism.
- Say what you do not know. Throughput, rate limits, and field coverage vary by space, so recommend a small test.
- Prefer a small real pilot over claims about scale.
- Separate migrating content from redesigning it.
