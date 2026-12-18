---
id: 946501cea149
kind: enhancement
title: sprint help does not point a reviewer to the supervisor skill
seq: 4856
status: done
priority: p2
labels:
    - workflow
created: 2026-12-18T23:46:21.023547Z
closed: 2026-12-18T23:54:42.285754Z
---

Seen 2026-12-18: an agent reviewed and handed off Sprints 929 and 930 from an interactive session and never met the shipped supervisor skill ('bashy supervisor'). Only the steward's lease brief and the conductor skill name it; 'bashy sprint --help', 'sprint supervise --help' and 'sprint handoff --help' do not. The rule must reach an agent from the commands it runs, not from a tool's start-up file. Candidate, to be reviewed first: one line in the help of supervise and handoff, and the same line when a sprint is handed to a manager with no reviewed terms recorded.
