---
id: 01a2933c-6952-7d5d-9296-cb31cee323b2
seq: 86
form: page
type: gotcha
title: 'bashy todo and the commit-msg hook: file store, sprint auto-link, states and trailers'
description: 'Explains that todos are files in the current checkout, that `todo add` joins the newest sprint unless told not to, that `todo edit --note` replaces the body, the states a story passes through, and the trailer rules the fail-closed commit-msg hook enforces. WHEN adding or editing a todo or story, a todo landed on the wrong sprint, a note was lost, `todo done` is refused, or a commit is rejected by the hook or logged "(bypass)" (keywords: todo add --no-sprint, todo edit --note, --sprint 0, sprint unlink, todo prepare, wontfix, Adhoc trailer, Sprint, Story, Story-ID, Agent trailer, commit-msg)'
tags:
    - todo
    - stories
    - sprint
    - commit
    - trailers
    - provenance
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:39Z"
---

# bashy todo and the commit-msg hook

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## The store is files in the checkout

- `bashy todo add` and `bashy todo edit` write story files into the current checkout,
  under `docs/todo/`. Nothing is shared until it is committed and pushed.
- `todo edit --title` renames the story file. Stage both the old and the new path:
  `git add -A -- 'docs/todo/<id>-*'`.
- When the checkout is shared with other agents, commit from a worktree or clone off the
  origin head.
- Edit titles and notes with `bashy todo edit`, never by hand, except for the append case
  below.
- Story ids shown by `sprint show` are 8-character prefixes. The full 12-character id is
  in the file name.

## `todo add` joins the newest sprint

- `bashy todo add` links the new item to the most recent or active sprint and prints
  `sprint: #N ...` after adding. A stray link puts unrelated work on another conductor's
  board.
- For a backlog idea pass `--no-sprint`. `todo add --sprint 0` is rejected.
- Check the `sprint:` frontmatter line before `git add`.
- Undo a wrong link with `bashy todo edit ID --sprint 0`, or
  `bashy sprint unlink N --repo <name> --task <number>`.
- `todo edit ID --sprint 0` clears the file, but the local sprint card can keep listing
  the story until it is unlinked.

## A `Sprint: #N` line in the body links the story

- A story body that contains `Sprint: #N` links the story to sprint N whenever its
  frontmatter has no sprint. `todo edit --sprint 0` cannot undo it, and `sprint end` then
  refuses ("story X is still todo").
- A commit-trailer template inside a story body must not name a number. Write
  `Sprint: #<the sprint that takes this up>`.

## Flags that differ from what you expect

- `bashy todo edit --note` replaces the whole body. Notes are silently lost. Read the item
  first and append by hand (edit the file after the frontmatter).
- `todo add` has no `--body` and no `--depends`. Use `todo add --note "..."`, then
  `todo edit ID --depends X`.
- `bashy todo status ID wontfix` has no `--plain`.

## States

Stored states, in order:

1. `todo`
2. `ready`, set only by `bashy todo prepare ID`
3. `assigned` or `doing`
4. `submitted`, set only by `bashy sprint submit`
5. done, set by `bashy sprint accept`

- Deferred or will-not-do is `wontfix`, with a reason. Reopen with
  `bashy todo status ID todo`.
- A todo becomes a story when it is reviewed and ready in a sprint.
- `todo done` is refused for sprint stories. Use `sprint accept`.

## Commit trailers: what the hook requires

The `commit-msg` hook (`bashy sprint commit-msg`) is fail-closed.

- A delivery commit carries `Sprint:`, `Story:` and `Story-ID:`.
- A sprint-less commit (a README fix, a typo, an urgent applet fix, story filing,
  non-story docs) passes with `Adhoc: <reason>` in place of the three.
- `Adhoc: <reason>` goes in the final trailer block.
- `Sprint:` together with `Adhoc:` is refused.
- One `Story: #N` per commit. Several are refused.
- A `Story:` trailer requires `Sprint:`.
- A commit whose Story names a worker-assigned story needs `Agent: <assignee>`, or it is
  logged "(bypass)". The hook's WARN line names the assignee.
- Always add the `Agent: NAME` trailer to a story commit. A missing one auto-fails the
  sprint scorecard as "detected-bypass".

## Examples

A story commit:

```
fix(chat): refuse an empty recipient

Sprint: #N
Story: #SEQ
Story-ID: <12-char id>
Agent: <assignee>
```

Bookkeeping or unsprinted work:

```
docs: file the follow-up todo

Adhoc: story filing
```

## When the hook itself fails to run

- Symptom "bashy chat: unknown command <script>" on every `#!/usr/bin/env bash` hook
  means the shims in the bashy home were rewritten to exec another binary
  (todo 3d47facb). Until repaired, commit with a PATH that has a bash 4 or later ahead of
  the shims.
- With `BASHY_AGENT=<sprint seat>` exported, `git push` or commit in a claimed checkout
  can be refused by the session's own repository claim, and a pipe hides the refusal. Use
  `env -u BASHY_AGENT git push ...`, then confirm with `git ls-remote origin main`.
