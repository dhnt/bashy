---
id: 06f6232fbde7
kind: bug
title: 'bashy tar refuses -T FILE (read the names to archive from a file): a documented flag of both GNU tar and bsdtar'
seq: 4932
status: todo
priority: p0
created: 2026-12-20T11:36:41.431537Z
sprint: 945
sprint_id: dab7edc8-4768-532d-ade9-1352dd03e701
sprint_title: 'Measure Bash# communication across bands: person to agent, peer, premier to lower'
---

Seen 2026-12-20 on the dev box: tar -czf OUT -T list.txt printed 'tar: -T is recorded as a missing flag' and wrote nothing. Expected per tar(1): archive the paths listed one per line in FILE. Task: packing a list of evidence files. Worked around with the system tar.
