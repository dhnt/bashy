---
id: 01a29655-03b8-72fd-bb21-ae57338ae1f1
seq: 96
form: page
type: runbook
title: 'A sprint does not show on a new host: bashy sprint show creates the card from the committed stories'
description: 'Explains why a sprint filed on one host is missing from another host''s board and how the first verb that names it creates the card from the stories in docs/todo. WHEN a fresh clone or a new machine shows no sprint, sprint show answers not found, a sprint has a different number on another host, or you wonder whether to create cards for every sprint (keywords: sprint show, sprint_id, sprint_title, uuid, per-host board, in this checkout not on this host, fresh clone, new machine)'
tags:
    - sprint
    - board
    - new-host
    - clone
status: candidate
source:
    tool: claude
created: "2026-12-21T02:01:23Z"
---

Since 2026-12-20 an open sprint shows up without being named: a repository
sprint writes its state to `docs/sprint/<uuid>.md`, and `bashy sprint` creates
a card for each open record this host has none for, in the clone around the
working directory or, with none, in the repositories under `$BASHY_HOME/src`.
Commit that file with the sprint's stories. The rest of this page still holds
for a bashy built before that change, and for sprints that ended before
records existed.

A sprint filed on one host does not appear on the board of another host
until that host names it. This is by design, and one command creates the
card.

## Fix

From inside the clone that holds the stories:

```bash
bashy sprint show 947        # a number, a uuid or its prefix, or the title's slug
```

The first verb that names the sprint creates the card on this host from the
committed stories and says so once on stderr: "sprint: created #N on this
host from the stories in ROOT". The verbs that do this include `show`,
`take`, `start`, `plan`, `estimate` and `move`. Every later verb finds the
card by its uuid.

## Why

- The board is per host: its numbers, leases, threads and goals are local,
  and nothing syncs it. Git is the only carrier between hosts.
- What git carries is the stories in `docs/todo/`. Each story names its
  sprint in frontmatter: `sprint_id` (the uuid), `sprint_title` and `sprint`
  (the filer's local number).
- The new card has the same uuid. It takes the filer's number when that
  number is free on this host and the next free number otherwise. The uuid
  is the identity; the number is a label local to a host.
- When `docs/sprint-N-master-execution-plan.md` exists for the filer's
  number, the card takes it as its spec reference.
- The card starts in backlog. Two hosts hold two instances of one sprint
  that agree on what git carries (which stories, in which state) and on
  nothing else.

## What a fresh clone shows before any card exists

Plain `bashy sprint`, run inside the clone, prints a section under the
board: "in this checkout, not on this host (N)", with the uuid, title, story
count and the filer's number of each sprint the stories name. Nothing needs
creating to see what exists.

## When the section or the card does not appear

1. Wrong folder: the lookup reads the stories of the checkout the command
   runs in. Run it from the clone.
2. Clone not up to date: pull, then retry.
3. A number that names two sprints in the stories is refused with both
   uuids listed; use the uuid.
4. An installed bashy that predates this behaviour answers "not found";
   update bashy.
5. Stories with no `sprint_id` belong to no sprint another host can name.

## Create cards only for the sprints you will work

Do not create a card for every sprint in the checkout. A long-lived
repository's stories name hundreds of sprints, most of them ended; a card
for each one fills the host's board with work nobody on that host holds. The
listing under the board already shows them all. Name the one or two sprints
you are about to take, and leave the rest listed.

Source: `pkg/weave/sprint_from_repo.go` in yoke.
