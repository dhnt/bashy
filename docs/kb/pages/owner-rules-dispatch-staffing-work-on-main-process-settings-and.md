---
id: 01a2933c-5bfd-75c0-8493-26ac9e49da40
seq: 62
form: page
type: decision
title: 'Owner rules: dispatch, staffing, work on main, process settings and the improvement loops'
description: 'How work is dispatched across vendor agents: when work needs a story and a named team member and when any worker will do, staffing caps and bands, the work-on-main rule, the rule that process must pay for itself, and the human-in-the-loop default for the auto-evolve, feedback and heal/improve/learn loops. WHEN deciding whether work needs a story or todo, assigning stories to workers, choosing a vendor, creating a branch or PR, adding a process step or gate, or starting an unattended loop; keywords story, todo, one-off, team member, delegate, band, worker, branch, PR, auto evolve, intake, triage, feedback loop.'
tags:
    - dispatch
    - staffing
    - bands
    - branches
    - process
    - auto-evolve
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:36Z"
updated: "2026-12-29T03:13:12Z"
---

# Owner rules: dispatch, staffing, work on main, process settings and the improvement loops

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## Backlog staffing in A/O/C teams

Owner clarification, 2026-12-28. A manager is optional for planning and
tracking. Create the backlog card and stories without asking for an agent
choice. Leave staffing open by default. Record capabilities and constraints
so the same plan can travel between owners and hosts.

An account member, owner or contractor may have a different roster, model
selection and scope of authority. Resolve staffing at dispatch using the
executing owner's current authorized team on the target host. Recheck any
requested identity there. A preference on a card grants no authority and
does not transfer a lease. Preserve active ownership when directing work.

## Who plans, who implements

- The conductor writes sprint plans, story splits and acceptance. Workers implement.
  Planning is handed to a worker agent only after it proves capability on delivered
  stories (owner, 2026-11-20). Why: evidence before delegating judgment-heavy work.
  Record planning-quality signals in the evaluation ledgers.
- As sprint manager, delegate stories to worker agents and spread them across vendors.
  Include per-story agent and vendor assignments in the execution plan at dispatch (owner, 2026-11-07, clarified 2026-12-28).
  Why: do not drain one vendor's quota.
  - Match the story to band and strength: mechanical work to cheaper agents,
    design-heavy work to stronger ones.
  - Pick from `bashy agent list`.
  - Launch through `bashy weave` or sprint delegation.
  - Keep yourself to review, gate and merge.
- Use the full fleet across vendors for fast delivery. Conductor-class bindings may also
  be workers (owner, 2026-12-10, superseding an earlier preference). Probe an agent
  before `bashy sprint assign`.
- No story joins a supervised sprint that is already running, except work that needs
  action now (owner, 2026-12-28). Tell its supervisor.

## Story or one-off work

Owner, 2026-12-28. Ask one question first: is the work one-off and simple?

- **Yes:** any worker may do it, a named member included. No story is needed.
  Whoever starts the worker checks its result.
- **No:** it needs a story. Create a todo. If it needs action now, add it to a
  sprint or create a new sprint.
- **A story needs a named team member**, from `bashy agent list`. Its review is
  part of the story, so the reviewer is a named member too, and never the
  one who did the work. Add members to the team when more are needed.

## Staffing caps

- One worker per vendor per sprint (owner, 2026-11-24).
- At most 2 workers per vendor machine-wide across concurrent sprints.
- At most 2 to 3 headless runs on the dev box.

## Bands

- Ladder (owner, 2026-11-25): L1 QA, L2 coding, L3 story delivery, L4 sprint manager,
  L5 manager of managers.
- Band levels mean management scope: L4 manages a sprint, L5 manages sprint managers.
  Never propose a band from story throughput. Never apply a ladder auto-promotion
  yourself (owner, 2026-11-20).
- An app's minimum band is measured: every tested vendor model at the band passes cold
  with zero guesses, on at least 3 vendors. The result is a QA seal in `qa.json` plus
  `metadata.agent-requirements`.
- Skills must work for small local models, evaluated by a task pack on the gate host.

## Work on main

- Commit and push on `main` only (`dev` for the hosted plane). No new branches or PRs.
  Merge and delete local branches (owner, 2026-12-16). Why: dozens of unmerged branches
  and worktrees appeared after one day. The owner's words: "this is how shapeware should
  work".
  - Run tests first, then commit and push in the same pass.
  - A temporary worktree lands on main and is removed at once.
- While changes are local, resolve and merge them on the main line in each repository
  and push (owner, 2026-12-18). Why: PR and branch conflicts cost tokens and time.
- PRs and branches belong to the outside-contractor case, preferably one contractor per
  sprint. The owner's agent supervises and the contractor's agent manages.
- Merge each change as soon as it is reviewed and release resources early. Put every
  repository at its origin head before implementation and resync between merges
  (owner, 2026-11-24).
- Review, merge and clean up after work lands (owner, 2026-12-01).

## Process must pay for itself

- A step or enforcement exists to make work faster. Where it adds no proof (a review of
  a test result, or of a ruling), skip it openly and fix the tool so the skip is
  recordable (owner, 2026-12-17).
- Never fake a step: no approval under another name, no editing story files behind the
  tool.
- Provide the tools, do not impose (owner, 2026-12-17): a check (review, probe, approval
  step, state gate) is an option an owner turns on through policy. It is not a default
  every user must pass or waive.
- Process fixes are product settings (owner, 2026-12-16). The project's own working
  process is dogfooding. An improvement is done only when it is in dhnt bashy as a
  setting with a shipped default, steerable per outpost, team or organization, plus
  shipped guidance.
  - The project's own limits are its values of those settings, not product behaviour.
  - A steward ping is a stopgap. Say so when you use one.
- Agents may write their own scripts for what bashy lacks. Advise registering them as
  commands. Never forbid scripts (owner, 2026-12-16). Why: rod, not fish. A script that
  recurs is the evidence to build it in.
- Paid contractors (owner, 2026-12-18): fix only what is delivered, by when, and how it
  is judged. Offer tools and never require a way of working. Limits on who holds the
  money and the acceptance verbs stay on the owner side. They are not restrictions on
  the contractor.

## Sprint budgets

- Every sprint may carry a budget divided among its stories (owner, 2026-12-17). The sum
  of the story amounts never exceeds the budget.
- Until a field exists, the budget goes in the card's acceptance text and the story's
  share in the story note.
- Amounts stay out of public files.

## Auto evolve starts human in the loop

- Full automation is off by default. Intake only records backlog items. Triage is a
  session with the person (owner, 2026-12-16 and 2026-12-17). Why: the unattended chain
  created stories out of control and left about 100 branches.
- Never start, schedule or re-enable an unattended loop unless the owner asks in
  session.
- Approvals, waivers, closes and supersedes need the person present.
- Flow: sources, then intake, then backlog todo, then triage (owner, 2026-12-16).
  - Intake stays as is. Source classification is fixed. There is no "seen before?"
    decision at intake.
  - Merge, split, duplicate and priority judgment belong to the triage role. That role
    is the owner's assistant by default and can be reassigned. It chooses its own tools.

## The feedback loop

- Outline (owner, 2026-12-09): request queues, then triage and plan, then todo or
  sprint, then story, then a question and answer list, then answer or escalate one
  level, then repeat.
  - Map this onto existing pieces first.
  - Analysis researches facts and recurses into sub-questions within a depth and cost
    budget.
  - The cheapest adequate response may be a workaround now, with the fix as its own
    todo.
- Automatic bug feedback and automatic fix or shaping is built-in support for every
  shapeware-enabled app, dhnt bashy itself included (owner, 2026-12-07).
  - Runtime-error reports are p0 and fixed immediately.
  - Any user, public visitors included, can file a bug or a feature request.
  - Requests route through the chain of command's escalation and delegation
    (`bashy team`, a host admin role under the steward, a timed climb to the owner).
    This is not a new service.
  - No app-specific code. Rules are generic. Examples are fixture data.
- The field shaping loop is the same shaping workflow (wish, candidate, verify, activate
  or offer) with an agent or system as the source (a runtime error, an issue feed). It
  is never a separate flow. Plan it as source adapters plus one guard: bounds, off
  switch, log, override (owner, 2026-11-26).
- Heal, improve and learn are integral: verbs on existing commands (`bashy issue`,
  `feedback`, `sprint`, `weave`), MCP through the generic command tool, and an optional
  minimal view. Never a separate service. An outside idea earns a spike only for a
  measured gap, never code or a dependency directly (owner, 2026-12-12 and 2026-12-13).
- Person-facing parts of a feedback loop use plain words. Technical detail stays in
  `--json`.

## Self-learning goal

- Local small models are trained from each outpost's own outcomes. OTel traces linked to
  outcomes are the primary training source (owner, 2026-11-29).
- Local by default.
- A new model replaces the current one only through an evaluation gate with rollback.
- No premium-vendor outputs as training data.

## Bash# communication study

- Bash# communication is validated in three channels across bands L1 to L5: person to
  agent (the best translator), same band, and premier band to lower band
  (owner, 2026-12-20).
- Score mechanically, never with a model judge. The owner gives the go per channel.
