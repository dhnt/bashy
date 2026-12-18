---
id: 0e14013ee80d
kind: feature
title: 'F2.4b ''bashy source add|rm|test'': declare, remove and preview a source without writing the rule file by hand'
seq: 4814
status: todo
priority: p3
labels:
    - fabric
created: 2026-12-18T21:05:19.241718Z
---

Split from F2.4 (93b2de72) at the Sprint 929 supervisor review, 2026-12-18. Today an agent writes the rule file and previews it with 'bashy watch --rules FILE'. Built only if real use shows agents getting the file wrong; needs its own review first. Includes the schedule entry that keeps a rule running.
Reviewed 2026-12-18 (Sprint 930 supervisor review): held, not built. No declared intake rule exists on the dev box and no agent has been seen writing a rule file wrong. 'bashy source ls' (Sprint 929) and 'bashy watch --rules FILE' cover listing and preview. Take up on the first report of a wrong rule file.
