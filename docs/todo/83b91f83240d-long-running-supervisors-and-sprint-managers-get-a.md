---
id: 83b91f83240d
kind: task
title: Long-running supervisors and sprint managers get a fresh context without losing the work
seq: 1798146173
status: todo
created: 2026-12-27T17:44:00.483671Z
sprint: 891
sprint_id: b6311bca-6ae1-5b6f-8d2c-ceb84f0a6e34
sprint_title: 'The rod: an agent finds and adds any app or service as a Bash# skill-script, one command per step'
---

Owner request, 2026-12-27: a supervisor or sprint manager that runs for long hours becomes slow, costly and error-prone as its context grows. Compact it in a smart way; research the state of the art first.
The owner's first idea: (a) supervisor: clear and summarize daily; (b) sprint manager: when the budgeted time is up, write a handoff note by itself and restart; the supervisor decides whether the same or another manager takes over, by which agents are available. Perhaps part of the auto-evolve feature.
Owner, same day: the same applies to every other long-running role as appropriate: the steward, the personal assistant, and a site's on-duty genie (if any).

Research finding: do not build a compactor. Restart the role from the board at a task boundary, and put the rules back after every compaction the vendor does anyway. A day is the upper limit, not the main trigger. A spent time budget means stop or decide, never an automatic restart; a large context means a fresh session with the same deadline.

Proposed stories, in order:
1. After a compaction, clear or resume, the session-start hook also prints the role held, the active directives word for word, the deadline and the next action from the board (any role that holds a seat).
2. Context size, compactions and start time per session in `bashy chat sessions --json`; `unknown`, never 0, where a tool does not report it.
3. `bashy sprint refresh N [--to AGENT]`: note, checks, stop, prove stopped, start, hand over; workers keep running.
4. The same refresh for the steward and the personal assistant with the same agent. A site's on-duty genie: first check whether a long-lived session exists at all.
5. The existing supervise watch triggers it.

6. Re-planning at a refresh. Other agents change the same repositories, so a story can be fixed, outdated or blocked by someone else's change. At a refresh, bashy lists by command what moved since the plan was made: open stories whose files or modules changed, commits and closed stories that touch the same place, and the story's own failing test run again on current heads where one exists. No movement: no re-plan. The supervisor decides: keep, re-scope, close as already fixed (with the test as proof), or a full re-plan by the manager.
7. Learning. Each refresh and re-plan leaves an outcome record (trigger, cost, stories dropped or changed, repeated work, broken rules). Auto-evolve reads those records and proposes better triggers and limits; it changes only those settings, never a sprint, its budget or its rules.

Joins todo f22bedb547ab.

Owner, 2026-12-27: agrees with restarting the role. It belongs with auto-evolve as part of the self-improving strategy, and the triggers can be other signals too. Sprint managers re-plan from time to time, looking again at the source and the stories; because of the cost the supervisor decides, and the supervisor should be a premium model with good reasoning.

Status: stories 1 to 3 agreed; measure on real sprints, then 4 to 7. Order of work: after the assistant sign-in fix and the hub release.
