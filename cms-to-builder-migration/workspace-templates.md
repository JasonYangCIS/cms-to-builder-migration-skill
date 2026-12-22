# Workspace file layouts

The agent saves its working files in `migration-workspace/` (git-ignored). These layouts keep sessions resumable and let someone else read the files cold. Use them as a starting point. Change columns if your migration needs it. The layouts below are placeholders. Never put keys in these files, and keep customer data only in the git-ignored workspace.

`post-migration.md` has its own template: `post-migration-template.md`.

## `answers.md`

```
# Answers
Skill version: <x.y.z>   Profile: <light | standard | large>   Chosen by: <role>   Date: <date>

## <questionnaire section name>
| Question | Answer | Source | Owner | Status |
| --- | --- | --- | --- | --- |
|  |  | user / looked up (where) / from code, confirm | <role> | answered / blocked / not applicable |
```

Source says where each answer came from, so a reader knows what the user confirmed and what the agent found. Credentials are recorded by name and owner only.

## `plan.md`

```
# Plan
Profile: ...   Write path: <editor | CSV | MCP | script>   Tool language and runtime: <chosen by the user>
Tool owner after the run: ...   Publish policy: ...   Freeze date or delta plan: ...

| Phase | Gate signer (role) | Status | Date signed | Evidence or notes |
| --- | --- | --- | --- | --- |
| 1. Inventory |  | not started |  |  |
```

Add one row per phase from `playbook.md`. A phase is done only when the signer's decision is recorded here.

## `decisions.md`

The decision log table from `risks.md`, plus one row per decision made during the run. Add a short "why" so nobody rebuilds the reasoning.

## Manifests (`manifest-entries.tsv` or similar)

Keep one manifest per kind: entries, assets, assets copied from another space, and, if you recreate entries as published, an old-to-new map. They share these columns. One row per source item, written as the run goes:

```
source_id  source_type  target_model  target_id  state  wave  written_at  notes
```

`state` is one of: pending, draft, published, failed, skipped (with a reason in notes). The manifests are the rerun record, the reference re-map table, and the verification input. For a small run, a manifest of just source ID, target ID, and state is enough. Keep the notes column short and free of content or customer data.

## `summary.md` (at the end)

```
# Migration summary
- Source and target: <type of source>, <target space role>
- Counts per content type: in source / in scope / migrated / skipped (with reasons)
- What degraded or was dropped on purpose, and who accepted it
- Verification: what was checked, how, by whom, and what was not checked
- Publish state and who decided it
- Rollback: what was written, and how to back it out
- Open follow-ups: see `post-migration.md`
- Credentials: revoked (yes or no, by whom)
```

Check it for customer details before you share it.
