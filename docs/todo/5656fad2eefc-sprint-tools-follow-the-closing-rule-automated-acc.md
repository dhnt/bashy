---
id: 5656fad2eefc
kind: story
title: 'Sprint tools follow the closing rule: automated acceptance only, person checks to the UAT sprint'
seq: 4623
status: todo
priority: p1
labels:
    - chain-of-command
reporter: claude-fable5.2
created: 2026-12-16T04:15:46.250025Z
sprint: 902
sprint_id: 8586785d-6077-51a8-b301-870fa0ab49c9
sprint_title: 'Work flows at the speed an outpost can verify: flow settings with shipped defaults'
---

Owner rule 2026-12-16 (shipped as guidance in bashy 01ed91b2: kb who-decides-what rule 1, skills sprint.md 'Closing a sprint'): a sprint closes when its stories are done; its acceptance is automated end-to-end tests of its own stories; a check that needs a person is a row in the one standing UAT sprint (Sprint 901 on the dev box); a whole-use-case test is an automated harness row whose failing steps are stories on the owning sprints. This replaces the first wording of this story (acceptance verdict apart from the count), which the owner corrected the same day.

Just enough in the tool:
1. When every story of a sprint is closed, the card says the sprint is ready to close and the manager is told; the steward's watch treats a ready sprint left open past the stall time as a stall.
2. 'sprint add' and 'sprint edit' flag acceptance text that needs a person or another sprint (words such as: the owner tries, on a real account, on a real phone, when Sprint N lands) and name the fix: move that part to the UAT sprint with 'bashy todo add ... --sprint UAT --kind test --label uat'. A flag, not a refusal.
3. A sprint can be marked as the standing UAT sprint: it is never reported as stagnant or overdue, agents cannot mark its rows passed, and its card lists for each row the build it needs and whether that build is installed.

Acceptance: sandbox test: a sprint whose stories are all closed is reported ready and is closed by its manager with no person; acceptance text that needs a person is flagged with the fix; a row of the UAT sprint cannot be closed by an agent session and is not counted as a stall.
