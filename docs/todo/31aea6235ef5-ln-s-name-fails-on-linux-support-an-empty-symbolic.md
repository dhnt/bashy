---
id: 31aea6235ef5
kind: bug
title: 'ln -s "" NAME fails on Linux: support an empty symbolic link target as POSIX requires'
seq: 4725
status: done
priority: p1
labels:
    - coreutils
    - posix
    - linux
created: 2026-12-17T00:46:41.993336Z
closed: 2026-12-17T07:54:19.904451Z
---

Root cause (demonstrated): on Linux the kernel refuses symlink("", path) and symlinkat("", ...) with ENOENT before any file system code runs (ext4, tmpfs, xfs, btrfs; kernels 6.8 and 7.3.6). Our ln passes the operand through, so `ln -s "" name` fails. macOS accepts the same command.

Requirement: POSIX.1-2016 says ln -s acts as symlink(source_file, target); symlink() treats path1 only as a string and does not validate it; its ENOENT applies to path2. XBD 4.13 (pathname resolution) says an empty symbolic link either fails resolution with ENOENT or resolves to the directory containing the link. So refusing an empty target is a restriction the standard does not provide for. Operator ruling 2026-12-16: supporting it is conformance, not a faked link.

Change (smallest that conforms):
- ln: when the target is the empty string and the host refuses it, create a real symbolic link that stands for the empty link (a reserved target that can never exist), so resolution through it fails with ENOENT. Hosts that accept an empty target keep the native call.
- One shared helper in coreutils for "read link contents" that reports the stand-in as the empty string; used by every utility that shows or copies link contents (ls -l, find, cp -P/-R, mv across file systems, pax, readlink, stat, test/[ as needed). No utility keeps its own copy.
- Document the limit: a program outside the product sees a dangling link with the reserved target.

Tests: unit tests on Linux for ln -s "" (created, exit 0), resolution through it (ENOENT diagnostic from cat, cd, ls), ls -l / readlink showing empty contents, cp -P and pax round trip, a non-empty control, and no change on macOS. Then one diagnostic run of the 52 affected conformance purposes on a disposable Linux host before any formal run.

Not in scope: kernel patches, changes to the test suite, any behaviour keyed to a test.

Result (2026-12-17):
- Landed on coreutils main: 12c8c3a2 (ln -s "" and the readers: ls -l, readlink, stat, file, cp, mv, pax) and ca2f5597 (file: a path through an empty symbolic link is a resolution error, as for cat; an ordinary missing operand keeps "cannot open" on standard output and exit status 0).
- Licensed pure-Go (Profile D) targeted runs on a disposable host, compared by test name with the formal run of 2026-11-26/27:
  - 52 sets at coreutils 12c8c3a2: of the 52 in-claim purposes that were UNRESOLVED, 50 PASS, pwd assertion 18 UNTESTED (the suite's own result when cd through the link fails), file assertion 853 FAIL. No UNRESOLVED left.
  - the file set at coreutils ca2f5597: assertion 853 PASS; the other 63 purposes unchanged by name.
- Root cause of the file failure: product gap. The first fix left file on the missing-operand path (stdout line, exit 0); the assertion accepts only a non-zero exit with a diagnostic, or the containing-directory result.
- Venue findings fixed in the private harness: the provider's host agent updates itself at first boot and broke the frozen-package check; an out-of-claim set in a selection makes the evidence unsealable.
- Still open: the full formal run on the final candidate confirms all 52 at ca2f5597; the questions to the certification authority (including whether this implementation and the file reading are accepted) are drafted for the operator to send.
- Pins: bashy pins coreutils ca2f5597. yoke, ycode, outpost and bashsharp still pin older coreutils commits.
