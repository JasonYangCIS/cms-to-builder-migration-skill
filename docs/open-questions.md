# Open questions

Working list. When one is answered, move the answer into the skill (with an evidence label) and delete it here, noting it in `CHANGELOG.md`.

## Builder behavior to confirm

- How does Builder break ties between two published pages with identical targeting and the same URL?
- Why did a Write API update with only the URL field get ignored, while the content connector applied the same change? Is it documented?
- Can the Write API set targeting at create time reliably? What does an empty rule list mean for serving?
- Rate limits and throughput for the Write API and the content connector at hundreds or thousands of entries.
- Field coverage for assets and references through each path.
- Localization: how it works when enabled, and whether per-field or per-entry locales suit migrations better.
- Which targeting attributes beyond URL and device can be set programmatically.
- Whether the page model's SEO fields (canonical, Open Graph, noindex) can be added by a space owner.

## Skill quality

- Does the interview work in agents other than the one that wrote it? Which ones read the skill format natively?
- Does the interview need follow-up questions to be useful, or can it run from the files alone?
- Are the starting risk ratings right? They are typical guesses and have not been checked against engagements.
- What is the shortest version of the questionnaire a team will actually complete?
- Is one `SKILL.md` enough, or should sizing and planning be separate skills?

- Which agents can load this skill from a folder outside the repo they are running in? Is a copy, a submodule, or a plugin the best way to link it into an app repo?
- Does the code-context scan find registered components reliably across frameworks and SDK versions? The scan guidance is generic and untested.
- How much app code is it appropriate for the agent to read, and what should a team review before running it on sensitive code?

## Scope

- Should a worked example per source type (structured CMS, HTML-blob CMS) be added?
- Is a reference implementation worth adding, and at what tested scale?
- Should there be a one-page quick start separate from the full questionnaire?
