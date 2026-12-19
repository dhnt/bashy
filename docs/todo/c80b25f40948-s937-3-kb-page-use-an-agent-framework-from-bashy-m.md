---
id: c80b25f40948
kind: story
title: 'S937.3 kb page ''Use an agent framework from bashy'', measured: seated in minutes from the page alone, then a second framework with no bashy change'
seq: 4900
status: done
priority: p2
labels:
    - kb
reporter: operator
created: 2026-12-19T16:24:41.056477Z
assignee: pool-wziypnaurcychajg
sprint: 943
sprint_id: 5c2258e9-e0cf-5a91-be26-2fd81cffc1f5
sprint_title: 'A framework agent holds a deputy seat, and one kb page gets any framework in: the two stories Sprint 937 returned, re-reviewed'
depends:
    - a048c5675a52
points: 2
closed: 2026-12-19T21:52:34.205203Z
closed_by: pool-wziypnaurcychajg
submitted_by: pool-wziypnaurcychajg
submitted: 2026-12-19T21:43:38.610188Z
parent: 852d9374d065
---

Requirement 852d9374d065, goal g3. Returned unstarted from Sprint 937 and re-reviewed 2026-12-19.

What inspection changed. Sprint 937 delivered the example as one Bash# skill-script and a data-only recipe on plain bashy (`examples/crewai-crew`, bashy `e0c03ac2`); setup through `bashy uv` measured 35 to 59 seconds cold on the gate host. CrewAI 1.15.54 needs Python 3.10 to 3.13; bashy's default provisioned Python is newer, so the script pins 3.13. No image is needed and none may be named.

What remains:
1. One page in the kb that ships with bashy (`kb/defaults`, following its README): "Use an agent framework from bashy". Runnable steps only: what bashy needs to be there, the skill-script and the recipe, registering the tool and the agent, the restricted tool list, one turn, granting a short deputy seat if story 1 showed it works (else say it is not yet supported and point at the todo), cleanup. It says in one paragraph what makes another framework fit: a script that takes a prompt and answers, a recipe that names it.
2. One timed trial: a fresh agent session given the page and the task and nothing else, from a clean bashy home on a claimed gate-host lane, registers the crew and gets one answered turn. Target ten minutes from task to answer including setup. Record elapsed time, every command that failed, every guess the agent had to make, and the product diff (which must be empty). Fix what the page left out and rerun once.

Not in this story: the second framework (story 4), a second assistant vendor (todo 0315eee9df0f).

Judge: the supervisor reads the page (it tells an agent how to grant authority) and the trial transcript. A short review.
