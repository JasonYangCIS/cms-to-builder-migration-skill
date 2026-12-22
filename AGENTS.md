# Maintainer guide (for agents and people improving this repo)

This repo is a living skill. If you are here to plan your own migration, follow `cms-to-builder-migration/SKILL.md` instead. This file is for improving the repo itself.

## What this repo is for

Help for teams migrating content from any CMS into Builder.io, who fork or clone the repo and run the skill themselves: a discovery interview, a phased plan with gates, checklists, risk ratings, and Builder-specific notes. It started from a small pilot (about a dozen entries, one sandbox space) and a design discussion. It has been run once on a real migration. Most of it is still untested (see Known gaps).

Audience: the people running a migration, and the agents helping them. Write for them: "you" in human-facing docs, "the user" in instructions to an agent. Do not write as if one person is advising another.

## Principles to preserve when editing

1. **Advise, don't prescribe.** State the goal or property first, then list ways to get it. Do not require a tool, language, pipeline, or agent loop.
2. **Source-CMS agnostic.** Nothing in `cms-to-builder-migration/` may assume a specific source CMS. Target-specific (Builder) knowledge belongs in `cms-to-builder-migration/builder-gotchas.md` and is labeled.
3. **Few musts.** The only firm rules are the five safety rules in `cms-to-builder-migration/SKILL.md`. Do not add a new "must" without a written reason in `docs/decisions.md`. Prefer a recommendation with a reason.
4. **Honest about evidence.** See "Evidence labels". Never state something about Builder's behavior as fact unless it is documented or observed, and say which.
5. **No tool names in the skill core.** `cms-to-builder-migration/*.md` should work for any agent that can read files and chat. Tool- or connector-specific detail goes in clearly marked optional notes.
6. **Written for the person doing the migration.** No assumptions about who is advising whom, no internal jargon, no references to a specific company's staff or process.
7. **Prefer small and real.** Each added question or checklist item should earn its place.

## Evidence labels

Every claim about Builder or about how a tool behaves needs one label, written inline or in a table:

- `documented` with a link to the source.
- `observed` with the date and a short description of the setup (for example "sandbox space, Write API, 2026-12"). Say it is one space.
- `unverified`, as a question to test.

When new evidence contradicts an old note, edit the note, keep the date, and record the change in `CHANGELOG.md`. Do not silently delete a claim. An earlier theory in this project (that Builder derives the URL field from the targeting rule) was wrong, and was caught only by testing.

## How to make a change

1. Read `cms-to-builder-migration/SKILL.md`, then the file you are editing.
2. Make the smallest edit that does the job. Match the existing tables and wording.
3. If you add a question, fill all columns (question, why it matters, decision needed).
4. If you add a Builder note, add its evidence label and say how to test it.
5. Run `bash scripts/check.sh`. It must pass.
6. Add a line under Unreleased in `CHANGELOG.md` (what, why, evidence).
7. If the change reflects a decision or reverses one, add it to `docs/decisions.md`.
8. Commit with a message that says why, not only what.

## Versioning

The skill follows semantic versioning, MAJOR.MINOR.PATCH. The version lives in one place, the "Skill version" line in `cms-to-builder-migration/SKILL.md`, because that folder is what gets copied into other repos. The changelog and git tags live in this repo.

- **MAJOR:** a change that can break a run in progress or saved files. That means changing or adding a firm rule, renaming or removing a file or step that others rely on, or changing the workspace file layouts so older workspace files no longer fit.
- **MINOR:** new questions, phases, notes, or files that do not break older use.
- **PATCH:** wording, corrections, and evidence labels that change no behavior.
- **0.x:** before 1.0, anything may change in a minor version. Move to 1.0.0 only after at least one more real migration, ideally one run in a different agent, and when the firm rules and file layouts have stopped moving.
- Every change to a firm rule gets a `docs/decisions.md` entry, as before.

To release: move the Unreleased entries under a new version heading with the date, update the version line in `SKILL.md`, run `bash scripts/check.sh`, commit, create an annotated tag `vX.Y.Z` on that commit, and push the commit and the tag. Never move or reuse a published tag. If a release is wrong, make a new one.

## Privacy and scrubbing

Never commit real customer or company data, credentials, real space or entry IDs, real names, or personal details, even in examples. Use placeholders like `<space-id>`. `scripts/check.sh` catches common cases but is not a guarantee. Read your own diff. Working files from running the skill live in `migration-workspace/`, which is git-ignored.

## Where learning comes from

- Real migrations: use `docs/engagement-retro-template.md` afterward, then fold the lessons into the skill and `CHANGELOG.md`.
- Tests in a real space: record results as `observed` notes.
- Unknowns: write them in the file they affect, as `unverified` notes with how to test them. There is no separate list. Gaps that belong to the whole repo go under Known gaps below. When one is answered, update the note and its label, and record it in `CHANGELOG.md`.

## Known gaps

- Not tested in any agent other than the one that wrote it.
- Run on one real migration only (one source, one space, one operator). Other sources, locales, and larger scale are untested.
- Localization is described and its stored shape has been read back from two examples, but writing localized entries was never exercised. Personalization and targeting beyond URL were never exercised.
- Connector versus Write API guidance is from one small space. Rate limits and throughput are unknown.
- The code-context step (`cms-to-builder-migration/code-context.md`) was used once on a real app repo. Reliability across frameworks and SDK versions is untested.
- The scripted write API path (`migration-tool.md`), the profiles, the look-up-first triage, the MCP read-back of a pilot, the workspace templates, and the guardrails note are design reasoning and have not been run.
- The risk ratings, the ★ core questions, and the profile choices are design reasoning checked against one run. Revisit them after a second run.
- Builder behavior still untested is listed as `unverified` notes in `cms-to-builder-migration/builder-gotchas.md` and `cms-to-builder-migration/builder-mcp.md`. The biggest are write API semantics, writing localized entries, and behavior at volume.
- No worked example yet.
- No reference implementation is included on purpose. A separate script pipeline pilot exists (10 entries to 2 pages, scale unproven). Decide how it relates to this skill after a second real run. If one is added, label it one way to do it, with its tested scale.

## Things not to do

- Do not make the skill depend on a specific language, framework, or agent.
- Do not copy material from private or organization-specific sources.
- Do not turn recommendations into rules because it feels tidier.
- Do not remove a caveat because a claim sounds obviously right.
