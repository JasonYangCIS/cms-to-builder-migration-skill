# Enforcing the firm rules in tooling

The five rules in `SKILL.md` are only as strong as what enforces them. An instruction to an agent can be ignored or forgotten. A credential that cannot write cannot be misused. Prefer enforcement in the environment, and use instructions as a second layer.

Evidence: `unverified` as a set. In one real run (`observed`, 2026-12-21, one source, reported not reproduced), the source credential was not read-only and writes were blocked with dozens of deny rules in the agent's local settings. It held, and it depended on the list being complete.

## Ways to enforce each rule

| Rule | Ways to enforce it |
| --- | --- |
| 1. No publish, archive, overwrite, or delete without a human decision. The source is read-only. | A read-only credential for the source. A target credential or role that cannot publish or delete, where the plan allows. A dry-run default in the migration tool. A pre-write check that refuses publish, archive, and delete calls unless an approval is recorded that the agent cannot write for itself (the user runs the write command, or supplies a one-time confirmation). A list of source write tools the agent must not call, blocked in the agent's settings if it supports that. |
| 2. The mapping is approved by someone who read it. | Record the approver and date in `plan.md`. Have the migration tool refuse to write until that record exists, and have the user, not the agent, add the approval line. |
| 3. Nothing goes live until a pilot is reviewed and rollback exists. | Write to a sandbox or as draft first. Set the final state deliberately per wave. Review the list of what will be published before it is. |
| 4. Credentials are scoped and revoked. | One key per task and space. A short expiry if the platform allows it. Record the key's name and owner, never its value. Revoke it at the end and record that in `summary.md`. |
| 5. Never read or print secrets. | Keep keys in the environment or a secret store, not in files in the repo. Block the agent from opening `.env` and key files if its settings allow it. Redact logs. Run a secret scan before every commit (`scripts/check.sh` does a basic one for this repo). |

## Which guardrails fit which write path

| Write path | What enforces the rules |
| --- | --- |
| A script | A dry-run default, a pre-write check that needs a recorded approval, a write log, and the key from the environment. These live in the code. |
| An agent calling tools directly (an MCP or connector) | There is no place for a pre-write check in code. The guards are the gate stops in the conversation, an approval recorded in `plan.md` before each wave, blocking the tools the agent must not call in its settings, and what the tools cannot do (for example no publish tool). |
| The editor or a CSV import | Roles and permissions in the platform, and the importer's own review step. |

## No read-only source credential

If the source credential can write (`observed`, one run: the token could write), do not rely on instruction alone. List every write tool on the connector, block each one in the agent's settings, log it as a risk against rules 1 and 4 in `decisions.md`, and re-check the list when the connector changes.

## A pattern for rule 5

Load the key only inside the command that needs it, through an environment wrapper or a secret manager, and never open the key file (`observed`, one run).

## Check it works

For each guardrail you rely on, check that it holds without writing to real content. Read the effective settings, or the credential's role, to confirm writes are blocked. Or try the forbidden action on a throwaway object created for the test, in a sandbox. Never test a block by trying to write to real source content, because if the block is missing the write goes through. Record the result in `decisions.md`. A guardrail you have not checked is a guess.

If you cannot enforce a rule in tooling, say so in `plan.md` and log it as a risk against that rule.

## Agent settings (tool-specific, optional)

Most agent products can block specific tool calls, or run a check before a tool runs, through a settings file or hooks. How to configure that depends on your agent, so check its documentation. List the tools first (every create, update, delete, and publish tool on each connector), then block the ones the agent must not use.
