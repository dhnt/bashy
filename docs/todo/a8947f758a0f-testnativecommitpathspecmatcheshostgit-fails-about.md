---
id: a8947f758a0f
kind: bug
title: 'TestNativeCommitPathspecMatchesHostGit fails about 1 run in 10 on the gate host: the engine''s status misses edits git reports'
seq: 4944
status: done
priority: p2
labels:
    - git
    - test
reporter: claude-fable5.2
created: 2026-12-21T09:03:11.321917Z
closed: 2026-12-21T10:01:00.420254Z
---

Seen 2026-12-21 on the gate host (Linux, git 2.43) while testing unrelated git changes. Not caused by them: the test fails 3 of 30 runs alone on yoke `c97693c2` and 3 of 30 on the commit after it; the whole package passed 6 of 6 on both in the same session and failed once in an earlier run.

Evidence: after a `commit` with a pathspec, host git's `status` lists the files that were edited but not committed (` M a.txt`, ` M b.txt`, ` M dir/c.txt`), and the engine's `status` omits them. The trees are identical. The failing subtest varies between runs ("a deleted file", "--only").

Cause: not established. My hypothesis, unverified: the fixture rewrites files with content of the same length within the same timestamp tick as the index write, and the engine's status trusts size and mtime without the "racy git" re-hash that git does. If so it is a product defect in status, low frequency in real use. First step: make it deterministic by writing the index and the same-size edit with equal mtimes.

## Closed as a duplicate, 2026-12-21

Same failure as todo b6a65eba (Sprint 949), filed the same day by another session with more evidence. Work continues there; the gate-host evidence and the unverified hypothesis above are copied to it.
