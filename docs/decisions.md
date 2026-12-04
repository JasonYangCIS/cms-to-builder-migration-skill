# Decisions

Newest first. Add a row when a decision is made or reversed. Say why, so a later session does not re-litigate it.

| Date | Decision | Why | Alternatives considered |
| --- | --- | --- | --- |
| 2026-12-03 | The skill folder is named `cms-to-builder-migration/`, not `skill/`. The entry file stays `SKILL.md`. | `SKILL.md` is the name agents look for, so renaming it would break discovery. Skills are found by folder, so a unique folder name is what keeps a copy from colliding with a customer's own skills. It also matches the `name:` in the frontmatter. | Rename `SKILL.md`. Keep `skill/`. |
| 2026-12-03 | Reading the app's code is an optional step, not a requirement. | Code reveals registered components, routing, and redirects, which sharpens the mapping. But many teams plan before they have app code, and the code does not show the Builder space itself. | Make code context mandatory. Ignore code. |
| 2026-12-03 | The skill advises and does not prescribe a pipeline, language, or agent loop. | Teams use different tools, and small migrations may need none. Goals with options travel better. | Ship the reference pipeline as the method. |
| 2026-12-03 | Four firm rules only: no publish without a human decision, approved mapping, reviewed pilot plus rollback before production, scoped credentials. | These are safety, not method. Everything else is a recommendation with a reason. | Make every recommendation a rule. Make everything advisory. |
| 2026-12-03 | Source CMS stays agnostic. Target (Builder) knowledge is isolated in one labeled file. | The skill should help migrate from any CMS, but Builder-specific behavior is where teams get surprised. | Support a list of named source CMSs. |
| 2026-12-03 | Builder claims carry evidence labels (documented, observed, unverified). | A wrong claim was caught only by testing. Others would be too. | State findings as plain facts. |
| 2026-12-03 | A fresh repo, not a fork of the pilot repo, and no reference pipeline in v1. | Avoids carrying private data or untested scale claims. | Fork the pilot repo. |
| 2026-12-03 | Skill files avoid tool names. | Works with any agent that can read files and chat. | Write for one agent. |
