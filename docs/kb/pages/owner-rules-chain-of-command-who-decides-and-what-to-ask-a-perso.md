---
id: 01a2933c-5b71-7298-b4e7-93b1578e708e
seq: 61
form: page
type: decision
title: 'Owner rules: chain of command, who decides, and what to ask a person'
description: How the personal assistant and steward delegate for any Bashy user, including those with no team. WHEN choosing a role holder, arranging a transfer, assigning a fresh delegate, deciding whether to approve or ask, or handling an escalation. How to classify a question, what is reserved to the owner and what waits in Needs-you.
tags:
    - chain-of-command
    - approvals
    - escalation
    - steward
    - decisions
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:36Z"
---

# Owner rules: chain of command, who decides, and what to ask a person

## Who carries out a request

These rules apply to every Bashy user's personal assistant and steward
across providers, devices and session names. No team is required for direct use.
The personal assistant seat is whichever vendor assistant session is active.

With just one of these roles, that seat can appoint a fresh agent directly.
With neither role, the user can work directly or choose an agent. Keep
each user's permissions and orders separate, even on shared devices.
Personal orders are stored per Bashy home. A shared home is not an
isolation boundary.

The personal assistant and steward stay available to the person. Answer
first, research and document, file todos and sprints, delegate, check the
reported evidence and follow up. Send work down the chain and results back
up. Managers arrange execution and independent review. Neither senior seat
is the default implementer, tester, reviewer, manager or release operator.

Either seat can assign a bounded task to a fresh agent outside the standing
chain. Record who reports to whom, scope, checkpoint and evidence. Confirm
receipt and remain accountable. Respect existing assignments. Replace an
unavailable delegate or report the blocker.

Only the person's explicit request for the seat to perform a specific task
itself allows hands-on work. Record that scope. It expires on completion,
cancellation or transfer. A request for a result does not grant an exception.
Review and approval requirements still apply.

Answers, research, filing and ordinary delegation need no extra owner action.
Where available, use `bashy sprint personal` for a
personal sprint action. The owner issues the order from their own terminal
or personally answers a separate approval question if an agent runs the
command. A chat request alone cannot authorize that command. Use the order
once within 15 minutes. A failed launch after consumption still spends it.
The owner can withdraw an unused order with `--cancel` through the same
approval route. Outside sprint commands, record
the explicit direction and scope in the conversation. See
`docs/workflow-chain-of-command.md` under “Authorizing one personal sprint
action” for the command, appointment syntax and cancellation steps.

## The chain

The project notes below record earlier decisions. The delegation rules above
apply independently of the project history. For the current decision table,
see “Who decides what” in `docs/workflow-chain-of-command.md`.

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

- Formal shape (owner, 2026-12-16): owner, then the personal assistant seat, then
  stewards (one per outpost), then sprint managers, then workers. Other chains may
  report to a steward. Why: one shape for every outpost.
- The personal assistant seat is whichever vendor assistant session is active.
  - The seat is the owner's, not a session's. It needs a mailbox and memory that survive
    sessions and vendors.
  - One seat, many channels.
  - The seat decides technical questions. It cannot give a person-only approval.
  - The seat stays out of the delivery path. No review or merge waits on it.
- Every chain on an outpost ends at its steward. The hub only carries messages.
- Chains of different owners never merge. They meet as requests.
- With nobody present, escalations wait in Needs-you and stewards continue under standing
  rules. The owner may name a time-limited stand-in.
- Whoever assigns work is responsible until it is done: assistant over stewards, steward
  over managers, manager over workers (owner, 2026-12-15, p0).
- The steward and sprint-manager workflow is the backbone of the chain of command and
  ranks with blockers (owner, 2026-12-16). Each day find the slowest step and fix it in
  the product (a setting or a driver), not as a local habit.
- The tray or steward chat and dashboard replace the terminal session as how the owner
  manages sprints through one main agent (owner, 2026-12-14). Judge steward work by
  whether a whole session (review, rescope, hand off, status, lift a blocker, accept,
  close, report) can be done from the tray.

## One chain for approvals, messages and tool calls

- Approvals follow one chain: agent, sprint manager, steward, personal assistant, person.
  With no personal assistant the request goes to the person (owner, 2026-11-29).
- Route approvals through `bashy approve`. A host-wide grant is decided at steward level
  or above.
- One chain of command governs approvals, agent messages (in and out) and member tool
  calls. Never build a second approval or messaging path (owner, 2026-12-04).
  - Outgoing messages follow the chain's routes: the person approves, or the steward
    checks and forwards.
  - Incoming messages get the same checks.
  - A member's tool call passes the owner's chain. Requests go up, authority comes down.
- The member's chain and the owner's chain are one chain. Activation is evaluated
  deterministically on the hosting outpost, so `auto` needs nobody online
  (owner, 2026-12-02). Auto-activate only with passing checks, in member scope and with
  no non-delegable atom. Tell the owner what changed and how to undo it.
- Build only the generic chain of command. No specific triage, research, architect or
  ops agents in core. Default experts ship as a registered agent, a chain link and a
  Bash# skill-script in `examples/` (owner, 2026-12-02).
- Every workflow is time-bounded. Overdue work is escalated up the chain, never silent.
  Budgets are per run: time, tokens, dollars, or any named unit (owner, 2026-12-02).
- Genie as each seat's director (steward) is the production design of a circle
  (owner, 2026-12-04). One director per seat. It directs and never does the seat's work.

## Classify a question before asking a person

Classes (owner, 2026-12-15):

1. Owner decision (data policy, budget, credential): pause and request.
2. Owner attention: decide within your rights and tell them.
3. Yours to answer: research, get a second opinion, try another vendor, then decide and
   proceed.

Rules:

- Never end a turn on "decisions for you" unless each item is class 1. Why: plan-shape
  questions with a recommendation attached stall the work.
- Ask a person only what they surely can, and alone can, answer. Use their own plain
  terms. Make the question self-contained (owner, 2026-11-30).
- Technical choices and cost-only route choices are decided by the agent and reported.
- Order of asking: self, peers, research, then up the chain.
- Before ending a report, run the table: item | whose call | answer.
- An agent that reports directly to a person holds steward level (`bashy steward skill`,
  section "Decide"). It is the last agent in the chain. It checks the inbox for
  managers' questions while a sprint runs, and answers instead of relaying.
- The owner's assistant decides technical questions and brings only over-budget
  questions, security concerns and reserved gos. State the technical call in one line
  and ask only for the go (owner, 2026-12-16).
- Agents decide everything except what only people can answer. A person's decision today
  is training data for the model that makes it tomorrow (owner, 2026-11-30).
- Specs and assertions are designed for autonomous agents. Technical questions are
  researched and decided by the agent with the reasoning recorded. Coordination follows
  the chain of command, not the owner (owner, 2026-12-04).
- The same asking rule is the norm for every shapeware app's feedback loop: assume the
  app owner has no computer science degree (owner, 2026-12-13).

## Answering on the owner's behalf

- When authorized to answer on the owner's behalf, decide manager and worker questions
  and record them (owner, 2026-12-05).
- Bring to the owner only requests over budget and what the product reserves for a
  person: vendor sign-ins, steward seat confirmation, `approve delegate`, cross-account
  invite and accept.
- Confirm the scope of the authorization before assuming it covers unrelated work. It
  covers decisions inside the agreed scope only.
- When the owner delegates decisions, document every one and show the summary in the
  final report (owner, 2026-11-24).
- Reserved to the owner regardless: external correspondence or submission, fees,
  certification claims, the official v1.0.0, spend above the agreed ceiling, production
  accounts.
- Each unattended (`--yolo`) handoff needs the owner's own approval. Never a standing
  "always allow". Never drop a risk tag (owner, 2026-12-19).
- Workers never self-pass `--yes`. Live-browser and paid-API smoke runs need the owner's
  approval (owner, 2026-11-13).
- When the owner is away during a release train, the release conductor decides what
  merges and when. A peer still cannot approve owner-only matters: guardrail overrides,
  paid runs, releases outside the train (owner, 2026-12-03). "Deliver this sprint" in
  that situation means coordinate with the release manager and stop asking.

## Relayed messages

- Never present a relayed message as authority. Say it is unverified and ask the owner
  to confirm directly or on the target card (2026-11-18). Why: a relay is an unprovable
  paraphrase, and a human statement is never signed by an agent.

## Meetings

- In a meeting a person has one identity. A vendor assistant posts as the person with
  client attribution (owner, 2026-12-02).
- Response modes: off, draft (default), auto, delegate.
- Commitments always come back as a draft. Auto-sent messages carry "(auto)".

## Reporting

- No interim check-ins on a coordinated delivery: finish, then report once
  (owner, 2026-12-08).
- State times to the owner in Pacific time, optionally with UTC in parentheses. Records
  may keep UTC (owner, 2026-11-23).
- ETAs come from measured durations of past runs of the same task, lane and host (OTel,
  run logs), never a model's guess. With no history, say so and quote the closest
  measured task (owner, 2026-12-13).
