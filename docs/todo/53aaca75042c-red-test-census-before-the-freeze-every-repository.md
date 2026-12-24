---
id: 53aaca75042c
kind: test
title: 'Red test census before the freeze: every repository once in a clean lane, fix what is really red'
seq: 5191
status: assigned
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T08:38:50.922516Z
assignee: claude-fc54dc6e
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
---

Owner's rule 2026-12-24: known red tests are fixed before the release, not postponed as "red before". The board holds about 30 old todos on red or flaky tests, many probably fixed since.

1. Run every package of sh, bash, bashsharp, coreutils, yoke, bashy, outpost and ycode once at current main, in the authoritative lane: the Linux test host, a clean user home, no agent session or sprint lease in the environment. Use the existing dag targets. Split into independent parts, bounded so the host is not overloaded; take the host by claim.
2. List the red ones by name. Repeat each red one alone three times to tell red from flaky.
3. Close each old todo whose test now passes in that lane, with the run as evidence. Todos about a product fault that no test shows are not closed by this.
4. Every test still red or flaky: root cause first, recorded; then the fix where it lives, by one owner per cause. No skips, no loosened checks. A test that fails only inside an agent session is a test that does not isolate itself: fix that too (for example yoke 9f369f533538).
5. Not in scope: features, and anything needing a real account, money or live data.

Accept: a table of repository, commit, packages run, red before, green after; the freeze gate then finds no surprise. Size it at step 2 and report the list to claude-44adbcd5 before the fixes start.
