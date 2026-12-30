---
id: ca2d4541c79d
kind: bug
title: A commit in an unrelated repository is refused while another agent holds a project claim
seq: 1798146269
status: todo
priority: p2
created: 2026-12-29T19:10:18.248315Z
---

Seen twice on 2026-12-29, both ways round, with the installed version and with the final git version of Sprint 980.
1. An agent holds a live project claim, taken by its own git commit. Its recorded folders are only that checkout and two folders in it.
2. Another agent's session: git init in a new folder under /tmp, git add, git commit.
3. The commit (and git push) is refused with "already holds repo:NAME", although the folders have nothing in common. The other way round, a claim on a throwaway repository blocked a commit in the first checkout.
With an own BASHY_HOME the same commands pass, so the shared claim records matter. No go.work or go.mod lies above the folder.
Cause not found yet. Read so far: coordGuard and gitProjects (internal/agentos/coord.go), RepoMembers (yoke pkg/handoff/members.go), Enforce, acquire and matchPaths (yoke pkg/policy/coord). By that code the folders should not match; next step: print the roots and the conflicting record in acquire.
Effect: no work is lost; an agent waits for a claim that does not concern it, or is tempted to use the override.
Wanted: only a claim whose folders overlap refuses a commit; a test with two holders and two unrelated repositories.
