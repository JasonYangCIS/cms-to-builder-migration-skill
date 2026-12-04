---
name: cms-to-builder-migration
description: Plan and run the decision-making side of migrating content from any CMS into Builder.io. Interviews the person running the migration, sizes the work, flags risks, and produces a plan with decision gates. Use when someone is planning, scoping, or reviewing a CMS to Builder migration.
---

# CMS to Builder migration guide

This skill helps the person running a migration plan it well. It advises. It does not require any particular tool, language, or pipeline. Use whatever the team already has: scripts, a connector, an agent, a spreadsheet, or manual work.

The person you are helping is the user. They know their content and their constraints. You know the common failure points. Ask, do not assume.

## What to do

1. If you are running inside the user's application repo, offer to read the code for context first, following `code-context.md`. This is optional. Never read secrets, and treat what you find as "from code, confirm".
2. Read `questionnaire.md` and interview the user, one section at a time. Record each answer, an owner, and a status (answered, blocked, not applicable). Pre-fill from code context where you have it, and mark those answers for confirmation. Do not guess answers. If the user does not know, mark it blocked and say who might.
3. Save the answers in `migration-workspace/answers.md`. This folder is git-ignored so nothing sensitive is committed by accident.
4. Use the answers to size the work and rate the risks with `risks.md`. Explain the top risks in plain words.
5. Build a plan from `playbook.md`: the phases, a gate for each, and a named person who signs each gate. Save it in `migration-workspace/plan.md`.
6. Walk `considerations.md` with the user before the pilot and again before cutover. Raise anything that has no owner.
7. If the target is Builder, apply `builder-gotchas.md`. Those notes are Builder-specific and labeled as observations.
8. Keep decisions in the decision log in `risks.md` (copy it into `migration-workspace/decisions.md`).

## Firm rules (safety, not method)

These are the only musts. Everything else is a recommendation with a reason, and the user may choose differently if they understand why.

1. Nothing is published without an explicit human decision.
2. The content mapping is approved by a person who has read it.
3. Production is not touched until a pilot has been reviewed and there is a rollback story.
4. Credentials are scoped to the task, and revoked when it is done.

If the environment cannot enforce these rules, say so, and ask the user to enforce them in tooling.

## How to give advice

- State the goal first, then list ways to reach it. Do not prescribe a mechanism.
- Say what you do not know. Throughput, rate limits, and field coverage vary by space, so recommend a small test in the user's own space.
- Prefer a small real pilot over claims about scale.
- Keep migrating content separate from redesigning it.
- Do not ask the user to paste credentials or customer data into the conversation.
