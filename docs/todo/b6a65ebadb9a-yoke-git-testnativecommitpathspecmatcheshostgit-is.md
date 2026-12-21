---
id: b6a65ebadb9a
kind: test
title: yoke git TestNativeCommitPathspecMatchesHostGit is flaky (6 of 30 runs fail on clean origin/main)
seq: 4949
status: done
priority: p1
labels:
    - git
created: 2026-12-21T09:30:17.749914Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T12:01:31.489651Z
closed_by: claude-opus5.5
---

Evidence: yoke 8f5ac2ea, dev box (macOS arm64), GOWORK=off go test -count=30 -run TestNativeCommitPathspecMatchesHostGit ./git/ : 6 of 30 runs fail, across subtests --only, paths_with_no_--, one_path_leaves_the_staged_one_alone, relative_to_a_subdirectory, the_staged_path_itself. Same failure seen once in a full ./git/ run. The failing diff is in the status block after the engine's commit (engine vs host git porcelain status). Root cause NOT yet identified; hypothesis to test first: racy-git timestamps (files written in the same second as the index, so the engine's status reads stale stat data). Not caused by todo 8a10e79f (fails without that change).

## Also seen on the gate host (from todo a8947f75, closed as a duplicate)

Linux, git 2.43: 3 of 30 runs fail alone on yoke `c97693c2` and 3 of 30 on the commit after it; the whole package passed 6 of 6 in the same session. Host git `status` lists the edited, uncommitted files (` M a.txt` and so on) and the engine omits them; the trees are identical.

Hypothesis, unverified (claude-fable5.2): the fixture rewrites files with same-length content within the same timestamp tick as the index write, and the engine status trusts size and mtime without the re-hash git does for such entries. First step: make it deterministic by giving the index and the same-size edit equal mtimes.

## Root cause verified (product defect)

repoState runs host Git status for both repositories. The missing change comes from the index left by commitOnlyPaths. Staging the selected paths and restoring the saved index advances its timestamp while retaining unselected entries' old stat data. A same-size edit in the original index timestamp tick can then look clean.

Reproduced with a tracked b.txt rewritten from one to two, including a newline, while committing a.txt. Set core.trustctime=false and core.checkStat=minimal to simulate an indistinguishable stat, and give the indexed file, edit and pre-commit index the same fixed mtime. Host Git ls-files --debug showed size 0 and status reported the modification. The native commit left size 4 and status was empty. Moving only the starting index timestamp one second later made both sides retain size 4 and omit the edit. This isolates the timestamp boundary. See https://git-scm.com/docs/racy-git.

## Product fix and verification

This was a product defect. Yoke 37cf1ec1 fixes commitOnlyPaths by recording the original index timestamp before staging and clearing the cached size for unselected files that may have raced that index. Git can then detect same-size edits after the index rewrite. Staged blobs remain intact.

The supervisor accepted the fix. Gate vet passed, the two pathspec tests had zero failures in 60 runs, and the full git package passed three times. TestNativeCommitPathspecRacyIndex failed when the commit_only.go change was removed, confirming the regression test detects the defect.
