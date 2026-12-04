# Maintainer guide (for agents and people improving this repo)

This repo is a living skill. You are probably here to improve it, not to run it. To run the migration interview, follow `skill/SKILL.md` instead.

## What this repo is for

Advice for migrating content from any CMS into Builder.io: a discovery interview, a phased plan with gates, checklists, risk ratings, and Builder-specific notes. It started from a small Contentful to Builder pilot (about a dozen real entries, one sandbox space) and from discussions about how a customer engineer would guide large migrations. Almost nothing here has been tested on a real customer yet.

Audience: customer engineers and the agents helping them, and sometimes customers directly.

## Principles to preserve when editing

1. **Advise, don't prescribe.** State the goal or property first, then list ways to get it. Do not require a tool, language, pipeline, or agent loop. No reporter/importer/verifier mandates, no Python mandates.
2. **Source-CMS agnostic.** Nothing in `skill/` may assume a specific source CMS. Target-specific (Builder) knowledge belongs in `skill/builder-gotchas.md` and is labeled.
3. **Few musts.** The only firm rules are the four safety rules in `skill/SKILL.md`. Do not add a new "must" without a written reason in `docs/decisions.md`. Prefer a recommendation with a reason.
4. **Honest about evidence.** See "Evidence labels" below. Never state something about Builder's behavior as fact unless it is documented or observed, and say which.
5. **No tool names in the skill core.** `skill/*.md` should work for any agent that can read files and chat. Tool- or connector-specific detail goes in clearly marked optional notes.
6. **Prefer small and real.** Do not add process for its own sake. Each added question or checklist item should earn its place.

## Evidence labels

Every claim about Builder or about how a tool behaves needs one label, written inline or in a table:

- `documented` with a link to the source.
- `observed` with the date and a short description of the setup (for example "sandbox space, Write API, 2026-12"). Say it is one space.
- `unverified`, as a question to test.

When new evidence contradicts an old note, edit the note, keep the date, and record the change in `CHANGELOG.md`. Do not silently delete a claim. An earlier theory in this project (that Builder derives the URL field from the targeting rule) was wrong, and was caught only by testing.

## How to make a change

1. Read `skill/SKILL.md`, then the file you are editing.
2. Make the smallest edit that does the job. Match the existing tables and wording.
3. If you add a question, fill all columns (question, why it matters, decision needed).
4. If you add a Builder note, add its evidence label and say how to test it.
5. Run `bash scripts/check.sh`. It must pass.
6. Add a line to `CHANGELOG.md` (date, what, why, evidence).
7. If the change reflects a decision or reverses one, add it to `docs/decisions.md`.
8. Commit with a message that says why, not only what.

## Privacy and scrubbing

Never commit customer data, credentials, real space or entry IDs, real customer names, or personal details, even in examples. Use placeholders like `<space-id>`. `scripts/check.sh` catches common cases but is not a guarantee. Read your own diff.

## Where learning comes from

- Real engagements: use `docs/engagement-retro-template.md` after each one, then fold the lessons into the skill and `CHANGELOG.md`.
- Tests in a customer's space: record results as `observed` notes.
- Open questions: keep them in `docs/open-questions.md`. When one is answered, move the answer into the skill and remove it from the list.

## Known gaps (see `docs/open-questions.md` for the working list)

- Not tested in any agent other than the one that wrote it.
- Not tested on a real customer engagement.
- Localization, personalization and targeting beyond URL are described but never exercised.
- Connector versus Write API guidance is from one small space. Rate limits and throughput are unknown.
- No worked example yet.
- No reference implementation is included on purpose. If one is added, label it one way to do it, with its tested scale.

## Things not to do

- Do not make the skill depend on a specific language, framework, or agent.
- Do not copy material from private or customer-specific sources.
- Do not turn recommendations into rules because it feels tidier.
- Do not remove a caveat because a claim sounds obviously right.
