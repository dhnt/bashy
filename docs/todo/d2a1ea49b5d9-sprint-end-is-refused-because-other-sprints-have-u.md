---
id: d2a1ea49b5d9
kind: bug
title: sprint end judges a stale shared checkout, not the clean clone it runs in, and does not name the files
seq: 5149
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T03:02:49.79008Z
---

Seen 2026-12-24 when closing Sprints 967 and 969. Every story accepted, every SHA on main, the records committed and pushed from a clean clone. `bashy sprint end`, run inside that clean clone, answered:

    sprint end: sprint #967 NOT stopped - the repos are not wrapped up: bashy: 18 uncommitted file(s)

Cause, corrected after a look at the files: the 18 (4 for Sprint 969) are the sprint's OWN story files in the shared umbrella checkout. They were identical to main, but that checkout was 37 commits behind, so git showed them as changed. Files of other sprints are only warnings, as they should be. The first version of this report blamed the other sprints; that was wrong.

Expected:
1. The check uses the checkout the caller is in.
2. A record whose content equals the one on the remote default branch counts as committed.
3. The refusal names the files, and says when the checkout is behind, with the command that fixes it.
4. A todo that belongs to no sprint is a warning, like the files of other sprints. On 2026-12-24 one such file, written by an agent of another sprint, still refused the end of Sprint 967.

Done when a test ends a sprint whose records are on main while the store checkout is behind, and still refuses for a record that is on no branch.
