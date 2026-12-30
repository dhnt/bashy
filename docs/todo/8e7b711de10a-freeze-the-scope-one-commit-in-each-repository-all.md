---
id: 8e7b711de10a
kind: task
title: 'Freeze the scope: one commit in each repository, all pins agree'
seq: 1798146217
status: done
priority: p0
created: 2026-12-28T13:16:17.035791Z
assignee: claude-opus5.6
sprint: 997
sprint_id: 198307fa-c116-54cd-8718-04b1a873bf51
sprint_title: Release v1.0.0-rc.64
closed: 2026-12-29T23:24:28.720582Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T23:17:59.416691Z
---

Plan: docs/plan-release-rc64.md, step 2. After 5471494ed9bd, Sprint 980 and the six repair stories of Sprint 996. bashy, yoke, ycode, bash, outpost and dhnt/examples name the same versions of each other, and the umbrella repository names them too and is pushed. Before its push: check the local records for private words. The compatibility with the live dhnt.io service is confirmed. Done when the pin tests pass on the frozen commits.

Added 2026-12-28:
- The umbrella is not pushed yet. Before its push the local commits are checked one by one, and a line that must not be public is taken out of the history, not only changed in a later commit. The coordinator has the details.
- Every pinned commit is in the main branch of its repository.
- Private story files stay out: files are added by name, never the whole folder.
- The work is done in a separate clone and agreed with the managers of Sprints 980 and 995 before main moves.
- From reading the changes, the live dhnt.io service need not be updated first. The check through dhnt.io in cda1cc605bf9 has to confirm it.
- After the freeze the scope does not grow.
- The licence record for bundled examples (8fe2e376ff47) is settled before the freeze.
