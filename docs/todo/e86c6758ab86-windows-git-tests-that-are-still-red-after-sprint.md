---
id: e86c6758ab86
kind: bug
title: 'Windows: git tests that are still red after Sprint 980''s repairs, by name and cause'
seq: 1798146255
status: todo
priority: p2
created: 2026-12-29T12:29:24.250389Z
---

Full run of yoke ./git on Windows, 29 Dec, yoke 0bcb8bb4 with portable Git 2.49.0. No lost work found so far. (A) Test fault, a fixed path /usr/bin/git: TestSymbolicRefMessageWritesHeadReflog, TestRoundThreeOperands, TestRoundThreeSymbolicLog, TestInheritedGitSettings, TestLinkedRepositorySelectors, part of TestSilentConformanceRepairs, and the TestApply... tests that stop the run. Use the host git found on PATH. (B) Test cannot provoke its case on Windows: TestMergePreservesUnrelatedEdits, part 'partial' (the too long link is written as a file; the local edit is kept). (C) To look at in the product: hooks. TestRepositoryHooksMatchGit (paths with backslashes, an edited message is not taken), TestSubmoduleCheckoutHook and TestGlobalCheckoutHooks (the hook leaves no trace), TestHookLookupAndLimits (a limited run accepts a hook). (D) Cause not known: TestDetachedWorktreesSharingBasename, TestSprint967DiffCheck (trailing CR), TestNativeWriteFormsLinkedWorktree (a link is written as a file, likely the new default), TestIgnoreConfigPrecedence (unknown escape sequence in a path). Start with C.

## Cause of three hook tests, 29 Dec (Rilke, read in the code)

TestHookLookupAndLimits (global, home), TestGlobalCheckoutHooks and very likely TestSubmoduleCheckoutHook have one cause: the tests set HOME, and Git for Windows reads the personal settings from HOME first; our git uses the Windows profile folder (os.UserHomeDir), so it does not see the settings. No hook ran in the limited run, so the limit was not passed by. Product gap: on Windows, when HOME is set and is another folder, bashy git ignores the personal settings there (name, email, hooks). Repair in one place that all callers use, with a test. TestRepositoryHooksMatchGit: the hook runs, but gets its path with backslashes; the edited message is still to be looked at. TestCheckoutKeepsLocalWork: 378 parts under a 3-minute limit on one processor; too slow, not hanging.

## Compared by name with rc.63, 29 Dec

44 tests are red on Windows with yoke 0bcb8bb4 (the list is in the run report); 96 names that were red in the runs of 28 Dec are green now. Of the 24 red names that were not on the old lists, 23 are tests that did not exist in rc.63, so no green one turned red; TestSprint967DiffCheck compares a line end CR while the portable Git there has core.autocrlf=true, a difference of the setting. Fixed path /usr/bin/git also stops nine tests of explicit repository paths, TestClusteredMessageAndLogFormat and TestExplicit...: they never ran on Windows. Still without a cause: TestCloneTemplateHook, TestCommitRenameSummaryMatchesGit, TestApplyReaderText; TestCommitReplacementLocks (rename of a lock that is open), TestConfigUserIncludes (likely HOME). First step of the repair: one helper that finds the host git, then run again.

2026-12-29, on the version of the second 980 merge: 41 of the names above are still red; TestNativeRm_MatchesHostGit, TestVerbsFromASubfolder and TestCheckoutKeepsLocalWork (with more time: 18 minutes, 4 workers) pass. Six of the apply tests stop because the test expects another error type when /usr/bin/git cannot be started: a fault in the test.
