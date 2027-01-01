---
id: 01a2933c-5ae6-738a-af07-f172fbbfdff4
seq: 60
form: page
type: decision
title: 'Owner rules: KISS, MVP, scope and sprint planning'
description: 'The owner''s standing rules for sizing work: smallest slice, one request one sprint, no story fan-out, scope control, backlog pruning and drafts before paid finals. WHEN planning a sprint, splitting a story, filing a todo, reviewing a plan, tempted to add scope; keywords KISS, MVP, spree, just enough, backlog, water mark, rescope, draft.'
tags:
    - kiss
    - mvp
    - planning
    - scope
    - sprint
    - backlog
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:35Z"
---

# Owner rules: KISS, MVP, scope and sprint planning

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` states the base rules (KISS / MVP, just enough, least cost that
proves it, never overkill, mass-change planning). This page keeps the detail it lacks.

## Smallest slice first

- Deliver the smallest slice that proves the goal, review and merge it, then iterate. List
  deferred extras as follow-ups (owner, 2026-11-07). Why: a broad design before a minimal
  working path delays everything.
- Keep slices small and check in sooner when scope grows (owner, 2026-11-08).
- "MVP does not mean broken" (owner, 2026-11-26): known bugs in scope are fixed in the
  sprint. The rest is the conductor's judgment.
- Released features must be complete and usable. Open parts go to a follow-up sprint
  (owner, 2026-11-24).
- A defect fix specs only what closes the defect. Leave hygiene extras out unless asked
  (owner, 2026-11-24).
- A small recurring friction is fixed now, as P0, the simplest way (owner, 2026-12-01):
  1. Check whether the mechanism already exists.
  2. Apply the stopgap live.
  3. Ship the smallest durable change.
  4. Defer extras. Do not open a sprint for it.
- For a one-off artifact change (a video, a page), edit the existing artifact in place
  and render a draft first. A reusable tool is a separate backlog decision
  (owner, 2026-12-02).

## The spree vocabulary

- The anti-pattern is a "spree": a coding, planning or spending spree.
- The rule is "just enough".
- The deterministic gate is the "spree check". Its verdicts are `just enough`,
  `a bit much` and `spree` (owner, 2026-12-13).
- The heal, improve and learn loops must themselves plan just enough.

## Direct instruction before a plan

- The sprint manager turns the owner's goal into the smallest worker instruction
  and dispatches it. The assistant and steward route delivery under
  `docs/workflow-chain-of-command.md`, including its fresh-agent option.
  Plan only what that leaves (owner, 2026-11-21). Why: a 20-story plan estimated at
  4 to 7 days covered work a worker did in 8 minutes.
- Check in the code whether the groundwork already exists.
- Keep measurement, release preparation and gates off the critical path.
- Prefer one generator pass over hand-split batches.
- Do not make up requirements or tools. Read the docs and inspect the code before
  proposing. Do not run an option survey for something the code settles
  (owner, 2026-11-07, repeated 2026-11-24).

## Sprints and stories

- One request maps to one sprint with the minimum end-to-end slice. Architecture
  documents may describe phases. Only the MVP is scheduled. The rest stays as unlinked
  backlog todos (owner, 2026-12-13).
- There is no sprint-count rule. Parts of one coherent solution are planned and designed
  in one sprint. Say why before filing more than one sprint for a request
  (owner, 2026-12-17).
- Do not fan out stories for a capability bashy already has. Per-audience variants are
  one workflow keyed by a parameter (owner, 2026-12-03). Example: shaping, circles and
  command schemas already existed, so ten planned stories were cut to four.
- Merge new findings into existing stories as they arrive. Do not file one story per
  finding (owner, 2026-11-29).
- Before splitting a story into child stories, say why in one line, or ask if the split
  is large. Keep the child acceptance equal to the parent's. Prefer one story when one
  worker can finish it (owner, 2026-12-08). Why: the owner questions unexplained fan-out.
- "The less subcommand the better" (owner, 2026-11-28): extend an existing verb before
  adding one.
- Keep the existing todo and story states. Map the owner's words onto them and name the
  smallest gap. No new statuses or migrations (owner, 2026-12-16).

## Review before start

- Review and rescope every new or backlog sprint with the owner before a manager is
  assigned (owner, 2026-11-21). Why: an existing plan file is not approval and misses
  later findings.
- A planning-only sprint produces no code.
- Stories removed in a rescope are not revived without the owner.
- Each sprint is reviewed before handoff, three steps per story (owner, 2026-12-18):
  1. Inspect the code. Do not assume. Do not repeat what exists.
  2. Apply KISS and MVP: the minimum feature. File advanced features as backlog todos.
  3. Follow best practice and common convention. Research the state of the art when
     uncertain.

## Review findings and scope

- When a review finds gaps, or another sprint's model, record them as "not in the MVP,
  filed when a need appears". Do not add stories, dependencies or test actors. Stop
  peers from filing follow-up stories on your behalf (owner, 2026-11-24). Why: shaping
  exists so owners add features later. Deliver the rod (one generic skill-script over
  existing verbs plus a runbook) and prove it once.
- Do not expand scope without the owner's approval. A test account's other associations
  (its host, app, profile) are not in scope. Record an idea as a todo and do not start it
  (owner, 2026-12-05).
- When a side issue appears in a session, file it and return to the session's subject
  unless the owner asks to pursue it (owner, 2026-12-08).
- An exploratory question from the owner is not a request for a todo. Do not file one
  unless asked (owner, 2026-12-16).

## Backlog size and priority

- Keep sprints and stories under a water mark tied to capacity. At the mark, re-evaluate
  goals and positioning, then consolidate, supersede and drop (owner, 2026-12-16).
  - Before creating a sprint or story, check whether one must be closed, merged or
    replaced.
  - Close a sprint the moment its stories are done.
  - Do not file a story per remark.
  - Never auto-drop blockers, the focus use case or items a person filed.
- Only blockers are automatically top priority. A blocker means an app or workflow does
  not work at all. An ordinary bug is weighed against features (owner, 2026-12-16).
  - Before fixing a bug, ask whether a planned or landed feature supersedes it.
  - Write "blockers first", never "bugs and blockers first".
- Backlog sprints are pruned to what the current priority needs. Convenience, pilot and
  tracking stories close wontfix and are refiled only if asked (owner, 2026-12-06).
- Sprints closed won't-do are not revived, mined or refiled proactively
  (owner, 2026-11-27).
- Once an app is shapeware-lifted, changes to it go through the shaping workflow as spec
  changes, not as separate sprints (owner, 2026-11-26).

## Drafts before a paid or limited final

- Draft first, final once (owner, 2026-11-12): iterate with cheap or free drafts until
  the owner says acceptable, then use the expensive or limited service once. Redo only a
  wrong piece. See the kb runbook `make-a-narrated-video`.
- A draft is a concept mock-up delivered in reviewable form: the artifact outside git, a
  contact sheet, and a one-page summary of placeholders (owner, 2026-11-13).
- For video, the draft is an animatic plus a storyboard table: a shot list on beats,
  visible shot numbers, subtitles in a font that covers the languages used, small fast
  stills.
- Fidelity ladder: A (text cards), then B (rough), then the final, which re-renders
  exactly the approved shots. The storyboard lock (`film lock`, a SHA-256) is the
  contract. Draft cost scales with shot count.
- Drafts use light models. Never plan a download of about 90 GiB for a draft. Measure
  real download throughput on a fresh file first (owner, 2026-11-13).
