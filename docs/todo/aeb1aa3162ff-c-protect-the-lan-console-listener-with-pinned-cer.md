---
id: aeb1aa3162ff
kind: story
title: C. Protect the LAN console listener with pinned-certificate TLS
seq: 5031
status: todo
priority: p2
created: 2026-12-22T10:34:46.631094Z
sprint: 955
sprint_id: b143bdd9-fa57-5553-a8a8-3dcdd43059f4
sprint_title: 'Reach any app or tool across outposts, owners and vendors: one reference, one gate, the view where the person is'
---

Candidate for owner confirmation after the walk. Pair help in yoke/pkg/webconsole/pair_cmd.go says “It does not encrypt the link.” The LAN console uses plain HTTP. Reuse the pairing design for pinned-certificate TLS. In the sandbox verify an encrypted connection to the expected certificate and rejection of a mismatched pin. Preserve device and approval rules.
