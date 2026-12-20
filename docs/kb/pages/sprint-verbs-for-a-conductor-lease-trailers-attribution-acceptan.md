---
id: 01a2933c-5432-72ee-bef3-e52298d1cb55
seq: 48
form: page
type: runbook
title: 'Sprint verbs for a conductor: lease, trailers, attribution, acceptance order and closing'
description: The order and environment the `bashy sprint` verbs need, what makes the scorecard record "detected-bypass", and how to close a sprint that refuses to end; WHEN a sprint verb is refused, the manage score is 0.000, a commit hook warns about identity, a story lives in another repository, or `sprint end` will not finish.
tags:
    - sprint
    - lease
    - trailers
    - attribution
    - scorecard
    - conductor
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:34Z"
---

# Sprint verbs for a conductor

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## Before the first verb of a session

- Export `BASHY_SPRINT_LEASE_TOKEN` and `BASHY_AGENT=<seat>` before the first sprint verb. One verb without them logs "detected-bypass", and the scorecard auto-fails the manage score at 0.000. This happened in many sprints.
- The token is shown once, at `sprint take`. Save it in a file with mode 0600 and source it. If it is lost, run `bashy sprint take N --owner NAME` again.
- `sprint take` needs a plan doc. The owner must be a name from `bashy agent list`.
- The lease goes stale after about 30 minutes without a checkpoint, and later verbs are then refused. Run `bashy sprint take N --owner NAME` again; add `--force` to take over a stale seat.
- A sprint handed to a later session resumes from `bashy sprint show N` (the continuity brief), not from notes.
- `bashy sprint show N` on a large sprint can take about 100 s. Wrap it in `timeout`.

## Managed and unmanaged sprints

- `sprint start N --owner NAME` without `--instruction` starts the clock with no managed session.
- With `--instruction` it launches a foreman-managed manager that holds the seat.
- For a managed sprint, never run seat verbs (accept, end and so on) from another session. They record bypass entries. Steer with `bashy sprint instruct N --instruction ...`, `bashy sprint comment`, `bashy chat steer` or `bashy mb`.
- A supervisor never runs sprint verbs for a manager's seat from its own session.
- Hand a sprint to a manager with `bashy sprint handoff N --to M --reviewer SELF -m BRIEF`.
- When a newly seated manager stays idle, read the foreman log at `foreman/sprint-N-manager/log` under the bashy home. A model that the fleet probe reported usable had hit its quota on the first turn.
- Sprint card edits from an unattributed session are logged under the last lease holder's name. Add `bashy sprint comment --author` to correct the record.

## Commit trailers

- Either `Sprint: #N`, `Story: #<seq>` and `Story-ID: <12 chars>`, or an `Adhoc:` trailer. Never both. The `#` is required. The `commit-msg` hook is fail-closed.
- Take the seq from `bashy todo list` and the 12-character id from the story frontmatter. Never guess.

## Attribution: what auto-fails the scorecard

- At `sprint end` the manage score auto-fails (0.000, "detected-bypass") when any commit's identity does not match the story's assigned agent. The commit hook only WARNS, so the failure shows up late.
- The hook keys on the STORY's assignee. Conductor bookkeeping on a worker-assigned story trips it.
- Before writing trailers, check the assignee with `bashy todo show <id>`. Reassigning a story does not update the assignee, so check again after a reassignment.
- For a commit on a worker's story, add `Agent: <assignee>`.
- For pure conductor bookkeeping, use an `Adhoc:` trailer plus your own `Agent:` and no Story trailer.
- Keep the worker's identity in `BASHY_AGENT` when you amend or rebase its commit. Set `BASHY_AGENT` for your own commits, or the hook warns that the identity is unknown.
- Workers' trailers come out as `Agent: agent-weave-issue-N`. A worker must commit under its agent name, not its weave identity. Rewrite the trailer when you cherry-pick. The warning auto-fails the score even for commits made in the worker's workspace.
- Manual merges of runs whose verify had pre-existing failures also record "detected-bypass".
- Run `bashy sprint show N | grep bypass` before `sprint end`.

## Assigning

- Always assign with `bashy sprint assign --verify CMD`, and add `--max-runtime` for long work. Without a recorded verify command the worker's submit fails with "requires a recorded verify command and result", and the run fails with its work preserved.
- Launch assigns one at a time. Concurrent assigns race the probe gate: "no fresh exact-binding probe".
- Probe bindings from the umbrella repository, not from a submodule.
- A worker needs its story on an ACTIVE sprint. Use `bashy sprint move N doing`, not `sprint start`.

## A story in another repository

- It is invisible to the sprint until `bashy sprint track N --repo ROOT`. After that, pass `--repo ROOT` to assign, claim, submit and accept.
- `sprint_id` in the frontmatter alone gives "explicit story ... resolves to 0 stores".
- Each failed assign leaves an empty FAILED weave run bound to the story. Free it with `bashy weave abandon N --disposition empty --yes`.
- Sprint stories must live in the repository the workers commit to, not in a docs repository.

## Acceptance order

1. `bashy sprint claim`. It is needed even for a story the conductor did.
2. `bashy sprint submit`.
3. Settle the weave run.
4. `bashy sprint accept`.

- Claim and submit need the card in doing. Accept needs the manager seat and the story claimed on an active sprint. Each step refuses out of order.
- For a worker whose run died: `bashy sprint submit ... --as WORKER -m EVIDENCE`, then `bashy weave abandon N --yes --disposition superseded --reason ...`, then `bashy sprint accept --agent tool:model`.
- `bashy todo done` refuses sprint stories. To close a story merged straight from a weave run: `sprint take`, then claim with `--force`, submit, and accept with `--no-rating`. Export `BASHY_SPRINT_LEASE_TOKEN` and `WEAVE_CONDUCTOR` first.
- Landing a worker's submodule commit from an umbrella clone:
  1. Fast-forward or cherry-pick it onto the submodule's main yourself.
  2. `bashy weave abandon N --yes --disposition superseded` (this skips the run's pin bump).
  3. `bashy sprint submit S STORY --as WORKER --repo CLONE -m ...`
  4. `bashy sprint accept S STORY --repo CLONE -m ...`
  5. Commit and push the story file.

## Ending a sprint

- `sprint end` refuses on uncommitted story files, on other sessions' dirty files in the shared checkout, and on stale consumer pins. It has no `--force`.
- Commit the story records first.
- With leftover runs: `bashy sprint unlink` its runs, remove the worker clone, then `sprint end`.
- If the blocker is foreign (another session's files, stale pins that were there before): `bashy sprint stop N --force --note ...`, then `bashy sprint move N done --force --reason ...`. Record that the stale pins were already there.
- Closing a backlog sprint: mark stories wontfix, `bashy sprint goal rm` each item, `bashy sprint edit --title`, commit the story edits, then `bashy sprint move N done --override --reason ...`. Move refuses on uncommitted files.

## Verb limits seen

- `bashy sprint goal add` takes `--id`, `--text` and `--story`. There is no goal-edit verb.
- `bashy todo` has no `--plain`. `bashy todo edit` has no `--quiet`.
- A todo retitle renames the story file. `git rm` the old path, or both paths stay in the store.

## Clean exit for a conductor

- Every repository on its default branch at the origin head, pins current.
- Unmerged work preserved as `refs/salvage/*` plus bundles.
- Seats released with continuity briefs.
- No claims, weave runs or background processes left.
- A public handoff doc `docs/handoff-sprint-N.md`, so the next manager does not release or close the same thing again.
