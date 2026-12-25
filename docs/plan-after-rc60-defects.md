# Plan: defects found after rc.60 (Sprint 982)

Owner, 2026-12-24: collect all these issues in one sprint and track them; no
agents working on them without tracking. This page and the sprint card are the
one place. **Nobody starts anything that is not a row below.** A new find
becomes a todo first; the sprint manager decides whether it joins.

## In work or waiting

| Order | Story | What | Worker | State |
|---|---|---|---|---|
| 1 | 55f7ccc649cc p0 | `ln -f`, `mv` lose a file | claude-01ac4145 | done, reviewed; branch s982-file-loss, not on main |
| 1 | 23a851449334 p0 | `mv -b`, `cp -b`, `install -b`, `ln -fb`: the backup overwrites the source | claude-01ac4145 | done, reviewed; same branch |
| 1 | 74db363ab9aa p0 | `git commit --amend` on a merge drops a parent | claude-b0c5fd5c | done, reviewed, tests pass on a Mac; yoke branch s982-final, not on main |
| 1 | 5a111d8ce21f p0 | `git worktree add` drops submodules | claude-b0c5fd5c | done, reviewed, tests pass on a Mac; yoke branch s982-final, not on main |
| 1 | 042e66641584 p1 | `git add` in a linked worktree of real git | claude-b0c5fd5c | done, reviewed, tests pass on a Mac; yoke branch s982-final, not on main |
| 1 | fb38816864b6 p1 | committer name ignored | claude-opus5.6 | done, submitted; test red before, green after on a Mac; Linux open |
| 1 | 6cc63a609fd4 p1 | clone of a local repository with a detached HEAD | claude-b0c5fd5c | done, reviewed, tests pass on a Mac; yoke branch s982-final, not on main |
| 1 | 457e5e9fc8dc p1 | line endings from `.gitattributes`; left out if it grows | claude-b0c5fd5c | done, reviewed, tests pass on a Mac; yoke branch s982-final, not on main |
| 1 | 7c972ed38dea p0 | `git commit` after a real `merge --no-commit` drops a parent | claude-44adbcd5 | done, tests pass on a Mac, second reader at work; yoke branch s982-final. Also: `git add` left a conflicted path unmerged |
| 1 | 8b2f9be8755f p2 | error reports stay out of Needs-you | claude-b0c5fd5c (bashy pin) | merged in the rc.61 working copy; not on main |
| 2 | c6da967508ac p0 | compare the final code with rc.60 | claude-44adbcd5 | rc.60 side running, no failure so far; final side not started |
| 3 | 92bc657ded13 p1 | options that report success but can cost a file | agy, reviewed by claude-opus5.6 | done, submitted; tests pass on a Mac; Linux and Windows open. The rest of the list is Sprint 981 |
| 3 | 9252838b0d51 p2 | `cp -Pb` always fails; nothing lost | none | after rc.61 |
| 3 | 0236d14ca4a0 p2 | `ln -f` with a missing source deletes the target, exit 1; a certification question | none | after rc.61, with the certification run |
| 3 | acc9bd2e4705 p1 | git file-loss check on Windows | none | waiting |
| 3 | ace2c1fc5282 p1 | red dependency tests, red in rc.60 too | none | moved to Sprint 983 |
| 3 | 6ae4fa360197 p2 | ycode terminal test under load | none | moved to Sprint 983 |

## Resume here (stopped 2026-12-24; the owner plans the next release first)

**Resumed the same evening: the owner said start.** [plan-rc61.md](plan-rc61.md) says
who does what. Steps 1 and 2 and the coreutils branch are together in one private
working copy for rc.61, not on main. The order was:

1. yoke branch `s982-final` (8675b2f9; it contains `s982-git`): a second reader for
   its last commit; Linux, Windows, the file-loss check and the private probes.
2. The bashy half of fb38816864b6: written, never run; a patch in the private
   handoff folder `regression-2026-12-24`.
3. One pin round: coreutils `s982-file-loss` (0f60df44, reviewed), yoke, ycode, all
   bashy modules with the branch `todo-8b2f9be8-silent-reports` (1119a562), umbrella.
4. The comparison with rc.60 (c6da967508ac), once, on the final code of the whole
   release: `side2.sh` and `cmp.py` in the same folder.
5. Order 3 of the table.

Proposed, not yet approved by the owner: Codex for the open git work and the
Windows check, Gemini for the options row, Muse for the red tests, Claude only
to review; at most two agents at once, subscriptions only.

## Waits for the owner's release decision

Tracked here, not part of closing this sprint.

| Todo | What | State |
|---|---|---|
| outpost 70f871886cec p0 | a request that needs approval is never collected on some machines | fix ready, needs a hosted update first |
| outpost 81981f45e4a7 p1, 92320f91b94c p2 | its two follow-ups | not started |

Five browser defects stay together in Sprint 978: no data loss.

## Already fixed after rc.60, before this sprint (record)

| Todo | What | Where |
|---|---|---|
| yoke 1cde30297c94, addfc0d25f93 | git deleted files real git keeps | yoke 60c68dfe, bashy 2635bdde |
| yoke c6e103185c94, 1cfbc651bfd6 | `git add` skipped a moved submodule; listings for the commit check | yoke cdd166a4 |
| 4c6ac09bd878 | Mac installer | outpost 6f25960, published |
| none | a test opened a keychain prompt | bashy 5b23b5f2 |

## Rules

One worker per row. Root cause on the todo, a red-first test, own clone, patch
reviewed by the sprint manager before any push. Order 3 starts only after order
2 is green. No missing option is added here: those are Sprints 980 and 981,
both planned and not started.

## Checks

yoke, bashy, ycode and coreutils tests beside rc.60 by test name; the sealed Bash gate,
86 of 86 in both modes; the git and `ln`/`mv` file-loss probes. No release here.
