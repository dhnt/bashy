---
id: c49ee88fdae6
kind: bug
title: 'Windows: outpost daemon survives schtasks /end, and the next task run starts a tree with no daemon of its own'
seq: 5013
status: todo
priority: p2
labels:
    - windows
created: 2026-12-21T22:02:13.009725Z
---

rc.59 QA, Windows QA host, rc.59 (outpost 0360ad1): schtasks /end /tn outpost ends the init tree, the bashy supervisord monitor and all units (job object, 80eb1f4c), but the supervised daemon 'outpost.exe start' survives (it is not in a job by design: its matrix-shell jobs may be detached deliberately; the scope exclusion recorded on 80eb1f4c) and spawns 'bashy service status'. schtasks /run then starts exactly one new tree (init + monitor), unchanged across a 1-minute trigger tick, but that tree has no daemon child: the surviving daemon from the ended tree keeps serving. Risk: the serving daemon is not supervised by the running init; after an upgrade the two could be different versions. Classification: product (known scope exclusion, now with an observed consequence). Fix direction: put the daemon in its own job with breakaway for the deliberately detached jobs, or have init adopt/replace a running daemon at start. Proposed for rc.59: known limit.
