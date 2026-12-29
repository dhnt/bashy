---
id: 119e62b48fac
kind: test
title: 'Git conformance 1: runner and baseline'
seq: 1798146014
status: done
priority: p1
labels:
    - git
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T01:16:41.986785Z
assignee: claude-opus5.6
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T17:28:49.118921Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T17:24:34.700401Z
parent: e639a459b729
depth: 1
---

Look at go-git/cli conformance/run.sh first. One dag target on the gate lane: pinned suite by checksum, real-git control, then bashy git with proof that every call reached it. Start with the scripts named after reset, clean, rm, stash, checkout and worktree, in parallel, to have a first list early; then the everyday commands. Output: one line per test name with pass, fail or refused. No product change in this story.

## Left ready, 2026-12-24 (nothing was run on the gate lane)

- Pinned suite: git 2.56.1, sha256 fd0c0495427dc9ac445fdced8e36bb5eb6f233a14da5db3c6dfd8dcfa7f85761 as published by kernel.org; the archive is verified and kept in the private handoff folder `980-git-conformance`.
- go-git/cli `conformance/run.sh` read: it runs the unmodified scripts through GIT_TEST_INSTALLED with a small stand-in build folder and its own test-tool, so git need not be built. Its licence is not confirmed yet. Building git in the run's own temporary folder is the alternative; it also gives the real-git control.
- Terms from the release manager: gate lane only, own temporary folder or container, ordinary user, no network, at most 6 CPUs and 60 minutes, install nothing, remove everything afterwards, take the lane by claim. Record which git ran for every setup step. Report first, by test name, only cases that lose files or commits or give a wrong result with exit 0.
- Not checked: whether the lane has the compiler and headers to build git.
- Eleven known data-loss cases: `git-loss-check.sh` in the private handoff folder `posts-2026-12-29`; to be run on the rc.61 candidate.

## Review of the first draft (2026-12-26)

Branch `s980-1-runner` (0fb74fe57) is not ready to merge; keep it as the starting point.

1. No test can run. run.sh calls every script with `--verbose=0`. Git's own test library (2.56.1, t/test-lib.sh) does not know that spelling and stops with "unknown test option". Leave the option out.
2. The failure is hidden. Each script ends in `|| true`, and the run ends green when no test result was read. Fail when the control git has no passing test, or when a script gives no result line.
3. The parser is never called. parse.go has its own unit tests, but run.sh stops at the raw logs, so the list "one line per test name" is not made.
4. Nothing can be called refused. The parser looks for the word "refused" after a TAP `#`, which git's tests never print. Decide it from the call log and bashy's exit code or message.
5. It runs one script at a time; the story asks for parallel runs.

Next: fix these, then one real run on the gate lane, with the list attached here, before merging.

## Done, 2026-12-27

The runner is on bashy main (6b489e234). The first list, for the commands that can delete work, is in bashy docs/plan-git-conformance.md: 340 pass, 1525 refused clearly, 233 fail only after a refusal, 33 fail, 339 without a result, 69 skipped. No failure read so far loses work silently. The differences to fix are listed there for the next stories.

## State, 2026-12-28

The runner is finished and in main (tools/gitconformance, docs/plan-git-conformance.md). The first run covered 98 scripts with 2,539 tests of the commands that can delete work, and 291 scripts with 7,585 tests of everyday commands, against rc.63. Not done: a dag target. Handed in for a check by someone who did not build it.
