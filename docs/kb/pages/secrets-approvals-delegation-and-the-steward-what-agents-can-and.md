---
id: 01a2933c-6676-7e38-bda8-2ef4f7af6bcf
seq: 81
form: page
type: gotcha
title: 'Secrets, approvals, delegation and the steward: what agents can and cannot do'
description: 'States how an agent uses a vault secret without seeing it, which approval requests an agent may answer and which stay with the person, how delegation and the team chain work, and what the steward refuses without a terminal. WHEN `bashy secret show` is refused, a secret pipes out as a placeholder, `approve allow` is refused, an agent needs to route a go/no-go, or a steward verb refuses "no terminal" (keywords: secret exec, secrets.map, token_ref, approve allow, --on-instruction, approve delegate, --risk security, money, bashy team, assistant, steward switch)'
tags:
    - secrets
    - approvals
    - delegation
    - steward
    - security
    - team
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:38Z"
---

# Secrets, approvals, delegation and the steward

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The shipped pages `working-rules-for-agents-who-decides-what` and
the shipped page "Should I ask or decide alone" state who decides what.
`run-the-host-steward-start-stop-restart-and-switch-its-backing-a` is the steward runbook.
This page records the behaviour of the verbs.

## Using a secret without seeing it

- `bashy secret show NAME` is refused for agent callers.
- Use `bashy secret exec NAME -- sh -c 'curl -H "Authorization: Bearer $NAME" ...'`. The
  value is exported under the secret's own name, in the child only.
- Rename the variable with `bashy secret exec NAME=VAR -- CMD`.
- Never pipe a secret out of `bashy secret exec`. The output is a redaction placeholder,
  not the value. If a file is needed, have the child write it to a 0600 file.
- Give a worker a vault token by name, never on argv. Three ways:
  - `bashy secret exec NAME=ENVVAR -- CMD`
  - a line `ENVVAR=@vault-name` in the bashy `secrets.map`
  - `token_ref` set to the vault name
  The host binding still wins over the others.
- A `secrets.map` line can also run a command: `AWS_BEDROCK_API_KEY=!bashy bedrock-key`.
- Capture a browser sign-in as a secret:
  `bashy browser --headed login URL --cookie token | bashy secret set NAME`. Do not add
  `--success-url` (bug a7dbe3e4; see the shipped page
  `browser-login-with-success-url-and-cookie-captures-the-url-not-t`).

## Short-term Bedrock key

- `bashy bedrock-key` mints a short-term Bedrock API key locally from the automation
  keys: at most 12 hours, bound to a region.
- Bind it as shown above. Never use `iam create-service-specific-credential` for this.

## The chain of command on a host

- The chain is `bashy team`: steward, then assistant, then owner.
- An agent cannot seat itself as assistant. `bashy team assign assistant --to instance/<uuid>`
  must come from the person or the live steward.
- The assistant link answers untagged requests by role alone.
- HITL routing extends `bashy approve`; there is no `hitl` verb. The alert shows on the
  sprint board.

## Delegation

- `bashy approve delegate --to NAME` sets one scoped delegate, normally the steward's
  agent. It is human-only and names one agent.
- Risk tags `deploy`, `security`, `credentials`, `money`, `delete` and `access` are
  non-delegable and stay with the person.
- Money-tagged requests pass to the owner unless the delegation names the assistant with
  `--allow-risk money`. Nothing infers "over budget"; the requester must tag
  `--risk money`.
- An agent's `approve allow` counts for a person only under that person's delegation that
  names it (right kind, same sprint and person). An agent never decides its own request.

## Refusals that are by design

- `bashy approve allow ID --on-instruction "WORDS"` is refused for a request tagged
  `--risk security`. Only the owner can allow it. A deny on instruction is accepted.
- The chain refuses an assistant's answer on a deploy-risk request even with
  `--on-instruction`. The owner must allow it in person. Ask only for the go.
- Never refile a request without its risk tag to get around a refusal. Give the owner the
  request id at once.
- A protected-edit `approve allow` must be the person's own action. A chat "yes" does not
  count. One route that worked: open a terminal script that shows the request and runs
  `approve allow` only when the person types `y`.
- Never take a person's decision through a multiple-choice dialog in a steerable session.
  An injected steer line can select the first option.

## Registering expert agents

- Register an expert agent with `bashy agent add` (a named tool:model binding, with
  `--description` and `--permission`). Remove it with `bashy agent rm`.
- The chain of command is generic. A role needs no engine code of its own.

## The steward

- One steward per OS account per host, by design. There is no CLI way round it.
- Seating a steward needs a person's terminal confirmation. `steward authorize` and
  `steward claim` refuse with no terminal. Never fake a TTY; a refusal is a finding to
  report.
- `steward switch AGENT`, or the owner typing `switch to AGENT` in the steward chat,
  changes the backing agent. Context is kept through named-agent memory (`bashy memory`).
- Switch, start and stop from chat are host-human and local only.
- The Steward app auto-starts a stopped steward unless `steward stop` left the
  stopped-by-user mark.
- The steward roots its registry in the OS account. A bare uid with no passwd record
  breaks it.

## Waiving a review on the record

- A review that adds no proof is waived on the record, not faked. The owner's waiver:
  `bashy sprint directive add N "<owner's reason>" --by operator --preapprove no-review:<short story id>`
  then `bashy sprint accept N STORY -m "<evidence>"`.
- If `sprint accept` still demands a reviewer and its error does not mention `no-review`,
  the installed bashy predates the waiver. Update bashy first.

## Workflows as data

- `bashy workflow` ships starter workflows as recipes: group-shaping, meeting, hand-off,
  share-and-shape, auto-issue-resolution. They are plain YAML and shapeable.
- A step's `via` names a registered command. Credentials are bound at registration by
  secret name.
- A step's `actor` is the point of contact: admin, else owner.
- Each run has a budget. `workflow charge RUN UNIT=AMOUNT` converts through a cost
  catalog.
- Escalate overdue steps with `bashy workflow overdue --escalate`.
