---
id: b6a65ebadb9a
kind: test
title: yoke git TestNativeCommitPathspecMatchesHostGit is flaky (6 of 30 runs fail on clean origin/main)
seq: 4949
status: todo
priority: p1
labels:
    - git
created: 2026-12-21T09:30:17.749914Z
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
---

Evidence: yoke 8f5ac2ea, dev box (macOS arm64), GOWORK=off go test -count=30 -run TestNativeCommitPathspecMatchesHostGit ./git/ : 6 of 30 runs fail, across subtests --only, paths_with_no_--, one_path_leaves_the_staged_one_alone, relative_to_a_subdirectory, the_staged_path_itself. Same failure seen once in a full ./git/ run. The failing diff is in the status block after the engine's commit (engine vs host git porcelain status). Root cause NOT yet identified; hypothesis to test first: racy-git timestamps (files written in the same second as the index, so the engine's status reads stale stat data). Not caused by todo 8a10e79f (fails without that change).

## Also seen on the gate host (from todo a8947f75, closed as a duplicate)

Linux, git 2.43: 3 of 30 runs fail alone on yoke `c97693c2` and 3 of 30 on the commit after it; the whole package passed 6 of 6 in the same session. Host git `status` lists the edited, uncommitted files (` M a.txt` and so on) and the engine omits them; the trees are identical.

Hypothesis, unverified (claude-fable5.2): the fixture rewrites files with same-length content within the same timestamp tick as the index write, and the engine status trusts size and mtime without the re-hash git does for such entries. First step: make it deterministic by giving the index and the same-size edit equal mtimes.
