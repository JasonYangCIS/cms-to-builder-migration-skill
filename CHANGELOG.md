# Changelog

Newest first. One line per change: date, what, why, evidence.

## 2026-12-03
- Added optional code-context step (`skill/code-context.md`): when run from an app repo, read registered components, routing, redirects, and the old CMS's types to pre-fill the interview. Never reads secrets. Findings are marked "from code, confirm". Evidence: design discussion only, untested.
- First draft of the skill: questionnaire, playbook, considerations, risk ratings, Builder notes. Based on a small pilot and design discussion. Evidence: one sandbox space. Not yet tested in a second agent or on a real migration.
- Added maintainer guide, decisions log, open questions, retro template, and the pre-commit scan.
- Reframed all text for the people running a migration (fork or clone and run it themselves), not for someone advising them. Added `migration-workspace/` (git-ignored) for answers and plans.
