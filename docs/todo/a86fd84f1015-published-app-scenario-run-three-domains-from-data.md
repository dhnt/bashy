---
id: a86fd84f1015
kind: task
title: 'Published-app scenario run: three domains from data'
seq: 4112
status: done
priority: p1
created: 2026-12-11T19:15:45.042566Z
assignee: codex-shape
sprint: 842
sprint_id: 748b4fe4-c444-5f07-9950-06571759f838
sprint_title: 'Published apps: a developer''s app is the upstream for many owners'
closed: 2026-12-19T15:58:46.21577Z
closed_by: codex-shape
submitted_by: codex-shape
submitted: 2026-12-19T15:50:42.090195Z
---

R10 whole. One scenario, three data rows (college tracker for one named school, recruiter pipeline, grant tracker): developer publishes signed app with a data pack and terms; a user finds it in the directory, self-joins, takes a copy, adds own records; developer updates data and the copy pulls; the user's wish reaches the developer; the user books a consult via the developer's professional starter; an effect-widening pull is held for go. Venue per worker rules (no containers on the dev box). Spec: docs/plan-shapeware-facets-surfaces-runtime.md R10.

Amended 2026-12-11 (owner review): each domain's data pack is hosted on a fake third-party store (not the developer's outpost). The run adds an official-listing row: a listed app shows as listed, a reported app is delisted, and the copy keeps working with its data intact and is told why.

Amended 2026-12-15 (owner): the developer is assumed to have the knowledge of a computer science student: a terminal, git and a git host account, one programming language, an assistant they already use. No release engineering, key management, hosting or packaging experience is assumed. The workflow stays general for anyone who wants to be a developer; this sets the knowledge level only, and nothing is coded for students. For this story: the developer in each of the three rows is a student-level developer who publishes with the shipped verbs and help only; the run fails if a step needs knowledge outside the level above, and that failure is filed as a gap. A fourth row is added: the developer starts from nothing (no key, no fork, no data pack) and reaches a published, signed app by following the errors and help alone.

Amended 2026-12-15, later (owner): the student and startup use case requires a GitHub account. GitHub is the default host here, not any git host; the host stays a setting so the workflow is general. In the sandbox a stand-in git host plays GitHub.

Execution order (2026-12-19). Final gate. Extend the existing starter gate with data rows and a cold start, plus delisting. Developers have GitHub and may be contractors. Use existing professional consultation and wish handoff, no marketplace or payment feature. Follow current sprint acceptance for 886, 887, 890 and 901. Record exact candidate and evidence.
