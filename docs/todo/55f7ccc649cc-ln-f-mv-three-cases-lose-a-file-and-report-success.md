---
id: 55f7ccc649cc
kind: bug
title: 'ln -f, mv: three cases lose a file and report success; same-named files are overwritten'
seq: 1798146018
status: done
priority: p0
labels:
    - coreutils
created: 2026-12-25T01:28:53.841178Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:43.249041Z
closed_by: claude-opus5.6
---

Two bugs in coreutils, not options. Both lose a file and report success. Found 2026-12-24 while comparing with GNU coreutils 9.13; not started.

1. In an empty folder: echo keep >a; ln -s a l; ln -f l a
   Seen: a becomes a link to itself, its content is gone, exit 0.
   Expected: a untouched, exit 1, "'l' and 'a' are the same file".

2. In an empty folder: mkdir p q d; echo one >p/a; echo two >q/a; mv p/a q/a d
   Seen: d/a holds "two", p/a and its content are gone, exit 0.
   Expected: d/a holds "one", q/a stays, exit 1, "will not overwrite just-created 'd/a' with 'q/a'". cp and install also overwrite here, but their sources survive.

3. In an empty folder: echo data >a; ln -s a l; mv l a
   Seen: a becomes a link to itself, its content is gone, exit 0.
   Expected: both untouched, exit 1, "'l' and 'a' are the same file".

## Confirmed 2026-12-24

p0, owner: a tool that loses a file and reports success is serious. All three were reproduced on current main and on rc.60. The Mac's own `mv` also loses the file in cases 2 and 3; its `ln` fails in case 1 but the file is gone too. GNU 9.4 refuses 2 and 3 but still loses the file in case 1; 9.13 refuses all of them. Older than rc.60, not a regression.

Fix: check before anything is removed. Refuse when source and target are the same file through a link; refuse to overwrite a file this same command just made (`mv`, `cp`, `ln`, `install`). A red-first test per case. POSIX behaviour otherwise unchanged.

## Root cause and fix 2026-12-24

Product defect, older than rc.60. `ln`, `mv` and `cp -P` compared source and destination as directory entries only, so a source that is a link to the destination passed as a different file. Nothing recorded which destinations the same command had already made.

The fix checks both before anything is removed, renamed or truncated. It refuses when the source's links end at the entry about to be replaced, and when a second source would replace a file this command just made. `cp -P`, `cp -R` and `cp -a` on such a link lost the file in the same way and are fixed too. Still allowed, because nothing is lost: another hard link to the file, numbered backups, the same source given twice, `ln -s` onto a link it just made, and files merged by `cp -R`.

POSIX.1-2008, 2016 edition:

- mv, step 2: if the operands "resolve to either the same existing directory entry or different directory entries for the same existing file, then the destination path shall not be removed". Step 4: if the destination "was created by a previous step, it is unspecified whether this will treated as an error or the destination path will be overwritten".
- cp, step 1: "If source_file references the same file as dest_file, cp may write a diagnostic message to standard error; it shall do nothing more with source_file". Step 3a: "The behavior is unspecified if dest_file exists and was written by a previous step".
- ln, step 1: for a destination created by a previous step it is unspecified whether ln reports an error or continues. Step 1b requires the refusal only when the destination "names the same directory entry as the current source_file". **In case 1 the entries differ, so the refusal goes further than the text asks.** GNU 9.13 refuses it too.
- install is not in POSIX.

Evidence: 44 new cases failed on the old code and pass now. The whole suite has the same results as its base (cd738ac0) by test name; the one failure, TestEnvChdirArgv0AndSplitString, is in both. The tests of the four tools also pass on Linux as an ordinary user. 260 command lines were compared with GNU 9.13 on a Mac and 9.4 on Linux; the project's stated reference, 9.11, was not run.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

Code: coreutils branch `s982-file-loss` (0f60df44), reviewed, not on main. Suite equal to its base by test name on a Mac; the four tools' tests pass on Linux.

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.
