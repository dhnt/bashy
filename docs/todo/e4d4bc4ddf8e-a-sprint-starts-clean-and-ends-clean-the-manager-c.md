---
id: e4d4bc4ddf8e
kind: story
title: 'A sprint starts clean and ends clean: the manager cleans up, the supervisor checks'
seq: 1798146128
status: todo
priority: p1
labels:
    - workflow
    - disk
created: 2026-12-27T04:09:41.609556Z
---

Owner, 2026-12-26: cleaning up is the sprint manager's work and the supervisor checks it. Weave workspaces, temp space and branches are released. A sprint starts from a clean state and leaves one when it closes. The rule is in docs/workflow-chain-of-command.md; this story makes bashy hold it.

What exists (yoke pkg/weave): 'sprint prune' reports and, with --apply, removes what is provably redundant; sprintCheckHygiene blocks 'sprint end' and 'move done' on uncommitted, unpushed or unmerged work in the repositories and runs linked on the card.

Why leftovers still got through at the close of 961, 986 and 990 (found by hand on 2026-12-26):
- the public bashy repository held 37 branches: 15 fully merged, about 10 superseded drafts, the rest real work waiting for a merge. The check reads the linked checkouts, not the branches a sprint pushed to the module repositories;
- agents used their own clones and temp folders, which no card names;
- folders, images and a claim on the test host are not looked at;
- leftovers count as 'reclaimable' and never stop a close; files with no known owner are only a warning;
- 'sprint start' and 'take' check nothing;
- nothing records that the supervisor checked.

Smallest change:
1. One list on the card of what the sprint made: workspace, clone, temp folder, pushed branch, test-host folder or image, claim, agent session. The verbs that make these add them; an agent can add one by hand.
2. 'sprint prune' reads that list. --apply removes only what is proven redundant, with the checks it has today.
3. 'sprint end' refuses while an entry is neither released nor kept with an owner, a reason and an end date.
4. 'sprint start' and 'take' show leftovers in the same repositories and refuse until each is assigned or released. No refusal for another active sprint's work.
5. The close needs the supervisor's check, run by a different agent than the manager, recorded on the card. When there is no supervisor, the steward does it.
6. One quick check for the manager and the supervisor (owner, same day: they must know at once, without probing). `bashy sprint check [N]`: the first line says CLEAN or NOT CLEAN; then one line per leftover with its owner and the command that releases it; exit code 0 or 1; `--json` gives the same record. It answers in about two seconds from the card's list and local state. A test host that does not answer is one line, "not checked", and counts as not clean. It changes nothing and needs no lease. It reuses the code behind `sprint prune`; Today shows the same record on the sprint card.
   Today `sprint prune` takes about one second, but its answer is buried: on 2026-12-26 it printed one warning for every uncommitted file in the shared checkout, whoever made it. Those belong in one line with a count.
7. A paused sprint carries handoff notes for the next manager (owner, same day). `sprint pause` already is `sprint handoff` and requires a message, but any text passes. Keep one verb and give the notes fixed parts, filled in by bashy where it can:
   - goal, and what is done, with proof;
   - in progress: story, workspace, branch, last commit, what is not pushed;
   - next step, as a command that can be run;
   - blocked on what or whom, and questions waiting for the owner;
   - checks running or last run, with their results;
   - what is kept (the list from 1), and why.
   Pause refuses when a part the manager must write is missing, and says which. `sprint take` and `resume` show the notes first and check them against the present state, so a stale line is marked. A manager that dies without pausing leaves the last checkpoint; `take` says so.

Every refusal names the command that fixes it.

Contract first: shapeware/chain-of-command, one assertion per case, including: another active sprint's work is never touched; a branch with a unique commit is never deleted; a sprint that made nothing closes as today; the check gives the same answer as the close; a pause with a missing part is refused, and a new manager resumes from the notes alone; an unattended run finishes with no person.

Related, not repeated here: 566ad7154d78 (hygiene duty and water mark), bf2f149daa87 (delete is the default), 1fc26dc9fb7b and 95a61d1f2176 (temp and build leftovers).

## Seen while cleaning up, 2026-12-26

The Linux gate host still holds about 90 folders, scripts and logs of closed sprints under its service root (838, 847, 851, 856, 914, 917, 918, 921 and older release checks). Some are evidence. No card names them, so nobody may delete them. The first use of the new list is to assign or drop these. The other public repositories hold old branches as well: yoke 22, ycode 6, outpost 6.
