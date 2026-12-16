---
id: f7701e52d965
kind: story
title: W4 Supersede is one recorded action with stated conditions
seq: 4699
status: done
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T18:20:48.768643Z
assignee: pool-wgx757vwbszmsc3c
sprint: 914
sprint_id: 9e692da2-1859-563c-8b27-568d29dda926
sprint_title: 'The workflow loop, first iteration: see real progress, act on stalls, close what is done'
closed: 2026-12-16T21:13:13.910402Z
closed_by: pool-wgx757vwbszmsc3c
prepared_by: claude-fable5.2
prepared: 2026-12-16T18:20:49.22271Z
prepared_digest: sha256:4a21d88aa96310af0bf3b4b6f4a06e4b93280a192d535e660233a92e7e26f1e9
submitted_by: pool-wgx757vwbszmsc3c
submitted: 2026-12-16T21:09:48.334611Z
---

Owner, 2026-12-16: 'since we have a superseded-by action, we must have the conditions when the state will be fired.' KISS.

Exists (inspected): nothing. There is no verb and no field for it. On 2026-12-16 eight sprints were 'superseded' by hand as free text in the reason of 'sprint move N done --force', and stories by 'todo status ID wontfix'. A superseded sprint is then counted as done, like a delivered one, and neither card points to the other.

Build one action and its conditions. Name of the verb is yours; reuse 'sprint move' and the story status verbs underneath.

WHEN it is the right action (the triggers; the verb asks for one of them as the reason):
a. the mark or the growth trigger was raised (W3) and the work is being replanned;
b. a sprint was reaped after a stall (W2) and is being reviewed as new;
c. the owner changed the goals or priorities;
d. a sprint outgrew its size, or its stories were rewritten so that the card's history misleads;
e. two sprints overlap;
f. for a story: a landed feature makes it irrelevant.
Otherwise finish the sprint; a sprint with most of its stories done is finished, not superseded.

CONDITIONS the verb enforces, refusing with the fix:
1. The replacement exists and is named: a sprint or story id, or for a story the feature story that landed. Never superseded by nothing.
2. Nothing in the old item is in progress: no story assigned, doing or submitted, no live lease, no run. Fix named: finish, yield or reap first.
3. Every open story of an old sprint gets a destination in the same command: carried to the replacement, or unsprinted to the backlog (the default), or closed with a reason. None is closed silently.
4. A carried story returns to todo and must be prepared again before dispatch.
5. Who may: a sprint's manager for its own stories; the steward for sprints on its outpost; the person anywhere.
6. Recorded both ways: the old item shows 'superseded by X', when, who and which trigger; the new shows 'supersedes Y'. The old sprint's end state says superseded, and the marks query (W1) counts it apart from delivered.

Test: a sprint with a story in progress is refused with the fix; with none it is superseded and both cards point to each other; open stories land where the command said and none is closed silently; a carried story is todo; a superseded sprint is not counted as delivered; an agent that does not hold the sprint is refused.
