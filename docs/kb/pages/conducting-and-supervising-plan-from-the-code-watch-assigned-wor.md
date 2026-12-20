---
id: 01a2933c-5551-7aae-a249-65f657fbd3ae
seq: 50
form: page
type: lesson
title: 'Conducting and supervising: plan from the code, watch assigned work, review for security, coordinate across sp'
description: 'Practices for the agent that plans, dispatches, reviews or directs sprints, beyond the verb mechanics: inspecting code before writing stories, checking that assigned work moves, what a review must read, reaching another sprint''s conductor, and director duties; WHEN you write a story or plan, assign work, review a submission, supervise a manager, or need another sprint''s conductor to act.'
tags:
    - conducting
    - supervision
    - planning
    - review
    - coordination
    - sprint
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:34Z"
---

# Conducting and supervising

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The pages `conduct-a-sprint-so-it-closes-in-minutes-the-reference-loop-and` and `plan-work-review-model` own the reference loop and the anatomy of a brief. This page adds the practices around them.

## Plan from the code, not from the discussion

- For EVERY story, before it is planned or assigned, inspect the code it touches. Record a dated "Code inspected" note on the story: what exists (file:line) and what is new. Plans built from story wording or design docs invented requirements twice.
- Inspect at the CURRENT heads and record the revisions inspected in the plan (owner, 2026-12-18). Five stories written from discussion were mostly already built.
- Before any "missing" claim, take an inventory at the source: `docs/INDEX.md` for the area, recent done sprints, design docs, code. Three times a "new feature" already existed, for example `sprint handoff --circle`, `sprint pool-serve` and `docs/design-fleet-dispatch.md`.
- Write the story as what remains. Say "not yet inspected", never "missing".
- Never cite a design doc or a done story as proof that code exists.
- Search for an existing meaning or hook before defining or placing a new one.
- Give one concise recommendation with cited evidence. Ask only what the sources leave open.
- Record design discussions on the story or todo, not only in chat.
- Check the board before proposing a new sprint of a kind that may already exist.
- Before writing a script, check `bashy dag list`, `bashy kb search`, the repository's `dag.md` and its scripts. Scratch copies are lost on a crash and other agents cannot reuse them. Reusable targets name hosts by role and take private values from configuration.

## Estimates

- The owner's rule (2026-12-14): the agent's estimate divided by 3.
- The floors that do not shrink: dependency chains, the serialized pin cascade, waits on claims, and real-agent browser lanes.
- Run `date` before stating a clock time in a report. Estimated times were about 20 minutes off twice.

## Whoever assigns work watches it

- Within about five minutes of assigning, check that the work was claimed and that something changed: a file, a commit, CPU time. Then keep checking on a schedule.
- Heartbeats and exit codes measure existence, not progress. A manager once sat at an approval prompt for 41 minutes.
- Escalate in order: nudge, step in, reassign.
- Report progress, never liveness.
- A supervisor's wait must cover blockers, not only the handback.

## What worked, measured

- Small sprints of 1 to 5 stories. One worker each with a complete brief that carries the decisions. Check at 5 minutes. Review the moment a story is submitted. Merge and pin at once. Then the next.
- A steward-over-managers chain closed nothing in 3 hours. The causes: managers asking for a go on single steps, free leases, unreviewed submissions, story fan-out, one gate.
- Judge a workflow by stories closed per hour, the oldest unreviewed submission, and dispatch-to-merged time. When the chain stalls, conduct directly.
- Parallel stories work when the seams are command lines written into the plan first. Still expect integration defects that only the gate lane finds: one sprint had 6. Budget conductor time for a lane iteration loop on any e2e written on the dev box; one e2e needed 15 harness fixes.

## Review

- Read the whole function, not only the diff. A new local variable once collided with an existing one.
- Read for security, not only for a green verify. A worker once re-implemented an apply path without the host, authenticity and admission checks.
- A missing safety-bar assertion, for example "tokens never reach logs", is a blocker, never a residual. A token was later found in an audit log.
- Watch for "verified" features whose assertions are all refusals. One took three contract rounds.
- A change to a shared layer (CLI, home rule, registry) is gated on ALL surfaces, not only the ones the worker says it touched. Run `conform run` from each surface folder with `--path` set to the repository root plus the surface folder.
- Tiny-profile tests hide the wiring between stages. A chained run on a real profile is the check.
- Accept a gate story only after the container lane, not on unit tests and vet. One story shipped a jq flag that bashy's jq lacked, and a CLI app add without argv.
- An owner-only command gate must be checked against hosted traffic before a release. A hosted call with no relationship stamp is refused, the owner included.

## Security review wording

- Word the outcome exactly: "defects found are fixed", name the open design questions, and state that a clean independent read of the final state is owed before any release.
- Never call the outcome safe or complete while the last change is unreviewed. Four independent cross-vendor reads each found a real defect after a "fixed" claim.
- Security review texts stay out of the public repository. The card gets the verdict only. Commit messages stay neutral.

## Supervising an agent-managed sprint

- Keep a ledger: per-story rows, a steers log with class, a decisions log.
- Read the automatic scorecard next to the ledger at `sprint end`. The automatic score fails on attribution even when delivery is sound.
- Report ladder promotions; never apply them.
- Never propose a model band from impressions. Record per-story delivery, rework, steering and gates, combine that with agent-bench evidence, and propose with evidence. The operator approves.
- Retiring an agent instance record cannot be reversed. Do not retire instances during a diagnosis.
- The sprint review rule lives in the shipped supervisor skill: `bashy supervisor`, source at bashy `skills/bashy/commands/supervisor.md`.

## Reaching another sprint's conductor

- Message its live session directly AND leave `bashy sprint comment N --kind blocker` on its card. Board mail to a stale per-sprint identity sits unread, and a board post does not wake a session.
- Pick the session by age and busy state. Say in the first line which sprint you think it is.
- Never tag or deploy another sprint's repository on its behalf.
- Re-confirm a relayed owner ruling with the owner before merging on it.
- When a release train holds a freeze, ask its conductor to message your session directly at state changes.
- Public note: bashy `docs/cross-session-messaging-sendmessage-and-mb.md`.

## Director for sibling sprints

- Answer managers' questions at once, with a decision and its reason. Agents must not stall on questions.
- Order the landings: the producer sprint first; the other rebases after its pin sync is announced.
- One pin claim at a time.
- Pass up only owner-level items, as one go/no-go.

## Rehearsal before a real-account run

- A rehearsal in sandboxes with fake accounts must be GREEN before any real-account run (owner, 2026-12-05).
- Cover the solo owner and the full multi-seat case as rows of one seats file.
- Three failures on any piece means stop and report.

## Shaping requests on a running app

- Owner view feedback is recorded in the surface's shapeware contract as a NEW numbered assertion, plus a feature entry and probe mode, that fails on the old build. Existing assertions are never edited.
- Per request: a story, a failing assertion that cites the request and its date, then the change.
- Shapeware text is tested with fresh agents that have no context. Every guess they make is a spec issue. One vendor converts, another runs it cold. Repeat after every change to the standard block.
