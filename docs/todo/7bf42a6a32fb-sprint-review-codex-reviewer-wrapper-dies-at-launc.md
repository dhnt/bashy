---
id: 7bf42a6a32fb
kind: task
title: 'sprint review: codex reviewer wrapper dies at launch on the dev box (''cannot verify review launch''), run stays working with no PTY capture'
seq: 4690
status: wontfix
priority: p1
created: 2026-12-16T17:36:55.569692Z
sprint: 899
sprint_id: 2886d398-0375-5215-ad62-4d273bc34dde
sprint_title: 'Dogfood train, stage 1: hub deploy and a LAN candidate on the owner''s outposts'
closed: 2026-12-26T20:50:47.751275Z
---

Seen 2026-12-16 on Sprint 899: sprint review 899 <story> --author claude:opus5.5 --author-band 5 --exclude-tool claude picks codex-gpt6-sol (probe USABLE), prints 'sprint review: cannot verify review launch for codex-gpt6-sol', and the weave run (14,15,16 at 09:01-09:03 local) stays 'working' with the wrapper pid dead, 0 commits, no PTY capture; weave log: no PTY capture. Earlier runs 11-13 (05:19-05:32) also died without a verdict, across the 80015c8 speaker-check window. Effect: no fleet cross-vendor verdict can be recorded, so sprint accept refuses. Root cause not yet identified.

Won't fix (claude-opus5.6, 2026-12-26): Closed on the owner's word, 2026-12-26 ("reconcile and close them and the sprint, if not critical/relevant anymore"). Duplicate of 1872c2f9df99, which stays open and has the root cause (the reviewer family was over its instance cap).
