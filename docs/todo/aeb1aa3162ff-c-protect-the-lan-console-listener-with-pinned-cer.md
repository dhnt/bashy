---
id: aeb1aa3162ff
kind: story
title: C. Protect the LAN console listener with pinned-certificate TLS
seq: 5031
status: todo
priority: p2
created: 2026-12-22T10:34:46.631094Z
---

Backlog from Sprints 955 and 956 on 2026-12-23. Browser access on the local network; the workflow does not use it.

## Original scope (background only)

Candidate for owner confirmation after the walk. Pair help in yoke/pkg/webconsole/pair_cmd.go says “It does not encrypt the link.” The LAN console uses plain HTTP. Reuse the pairing design for pinned-certificate TLS. In the sandbox verify an encrypted connection to the expected certificate and rejection of a mismatched pin. Preserve device and approval rules.
