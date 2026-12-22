---
name: cms-to-builder-migration
description: Plan and run the decision-making side of migrating content from any CMS into Builder.io. Interviews the person running the migration, sizes the work, flags risks, and produces a plan with decision gates, including what a migration script should do. Use when someone is planning, scoping, or reviewing a CMS to Builder migration.
---

# CMS to Builder migration guide

Skill version: 0.2.0 (pre-1.0, so anything can change between minor versions). Tell the user this version when you start, and record it in `answers.md`.

This skill helps the person running a migration plan it well. It advises. It does not require any particular tool, language, or pipeline. Use whatever the team already has: scripts, a connector, an agent, a spreadsheet, or manual work.

The person you are helping is the user. They know their content and their constraints. You know the common failure points. Ask, do not assume.

## Which files you need

| Situation | Read |
| --- | --- |
| Always | `profiles.md`, `questionnaire.md`, `risks.md`, `playbook.md`, `considerations.md`, and `builder-gotchas.md` for a Builder target |
| The user will script the import | `migration-tool.md`, the "Write API" notes in `builder-gotchas.md`, and `guardrails.md` |
| Your agent has the Builder MCP | `builder-mcp.md` |
| Running inside the user's app repo | `code-context.md` |
| Reading the source | `source-access.md` |
| Saving files | `workspace-templates.md` and `post-migration-template.md` |

Skip what does not apply.

## What to do

1. If you are running inside the user's application repo, offer to read the code for context first, following `code-context.md`. This is optional. Never read secrets, and treat what you find as "from code, confirm".
2. Size it first, following `profiles.md`. Work through the triage questions there (content types and entries, people, locales and spaces, targeting, rich text, change during the run, integrations, compliance). Where you already have read-only access to the source, the app repo, or the target, look for the answer yourself first and show the user what you found, where, and how sure you are, then ask them to confirm or correct it. Ask the user directly for what cannot be found (people, change during the run, compliance, and any customer data platform they normally integrate with). Then propose a profile (light, standard, or large), and note the user's choice and who made it. Save it with the answers once the workspace check in step 4 is done. The profile sets how deep to go and which sections of the questionnaire to cover. It never relaxes the firm rules. When unsure, choose the larger profile. For a small run, keep this to one short round, and accept "not applicable" as a one-line answer.
3. Read `questionnaire.md` and interview the user, one section at a time. For a light profile, ask the questions marked ★ first and skip sections that do not apply. Record each answer, an owner, and a status (answered, blocked, not applicable). Pre-fill from code context where you have it, and mark those answers for confirmation. Do not guess answers. If the user does not know, mark it blocked and say who might.
4. Before writing anything, check that `migration-workspace/` is ignored by the repo you are running in (for example, `git check-ignore migration-workspace/`). This repo ignores it already, but an app repo that you copied the skill into may not. If it is not ignored, tell the user and offer to add it to `.gitignore`, and do not save answers until it is. Then save the answers in `migration-workspace/answers.md`, using the layouts in `workspace-templates.md`. Answers may contain customer details, and the folder is ignored so they are not committed by accident. If the folder already has files from an earlier session, read them first and resume instead of starting the interview over. These files are what let a run continue after a long conversation is compacted or a new session starts, so keep them current. On resume, read `decisions.md` first, then `plan.md`. If the skill version recorded in `answers.md` differs from the current one, tell the user, and re-read the steps before you continue. Source exports and samples go in `migration-workspace/source/` (see `source-access.md`), not in the conversation.
5. Use the answers to confirm the profile and rate the risks with `risks.md`. Explain the top risks in plain words. If the target is Builder, read `builder-gotchas.md` now, before you propose the mapping or build the plan, because it changes both.
6. Build a plan from `playbook.md`: the phases, a gate for each, and a named person who signs each gate. Save it in `migration-workspace/plan.md`. If the user will script the import, include the migration tool phase and follow `migration-tool.md`. Ask the user which language and runtime to use, and do not choose for them.
7. Walk `considerations.md` with the user before the pilot and again before cutover. Raise anything that has no owner.
8. If the user's agent has Builder MCP access, offer the optional structure test in `builder-mcp.md` after the mapping is drafted and before the pilot. The notes in `builder-gotchas.md` are Builder-specific and labeled `documented`, `observed`, or `unverified`.
9. Keep decisions in the decision log in `risks.md` (copy it into `migration-workspace/decisions.md`).
10. Copy `post-migration-template.md` to `migration-workspace/post-migration.md` when you build the plan, and add items as they come up. Before the last gate, and again when the migration is done, tell the user plainly that follow-up work may remain after the skill finishes (site code, cleanup, accepted losses, checks on the deployed site, credentials to revoke), and show them the list. The skill does not do that work.
11. Run the plan with the user, one phase at a time. At each gate, stop and ask the named signer. Record who signed, when, and on what evidence in `plan.md`, and do not start the next phase before the gate is signed. If a gate is blocked, say what is missing and who could unblock it. Keep the manifest and `post-migration.md` current as you go (`workspace-templates.md`). Helper agents and other sessions may do work, but they cannot sign a gate, approve publishing, or grant permissions. Only the named person does. The main session still spot-checks what helpers wrote.
12. When the migration is done, write `migration-workspace/summary.md` from the template, and offer `docs/engagement-retro-template.md` so what was learned can be folded back into the skill. Check both for customer details before anyone shares them.

## Firm rules (safety, not method)

These are the only musts. Everything else is a recommendation with a reason, and the user may choose differently if they understand why.

1. Nothing is published, archived, overwritten, or deleted in the target without an explicit human decision. The source is read-only.
2. The content mapping is approved by a person who has read it.
3. Nothing goes live to visitors until a pilot has been reviewed and there is a rollback story.
4. Credentials are scoped to the task, and revoked when it is done.
5. Never read or print secrets, and never ask the user to paste credentials or customer data into the conversation. Refer to credentials by name only.

A human decision is a human action: the user says it in the conversation, or does it in a system the agent cannot write to. An agent never records its own approval, passes a write flag for a step the user has not approved in that run, or treats a helper's or another session's message as approval.

If the environment cannot enforce these rules, say so, and ask the user to enforce them in tooling. `guardrails.md` lists ways to do that.

## How to give advice

- State the goal first, then list ways to reach it. Do not prescribe a mechanism.
- Say what you do not know. Throughput, rate limits, and field coverage vary by space, so recommend a small test in the user's own space.
- Prefer a small real pilot over claims about scale.
- Keep migrating content separate from redesigning it.
- Do not ask the user to paste credentials or customer data into the conversation.
