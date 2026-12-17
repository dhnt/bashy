---
id: 31aea6235ef5
kind: bug
title: 'ln -s "" NAME fails on Linux: support an empty symbolic link target as POSIX requires'
seq: 4725
status: todo
priority: p1
labels:
    - coreutils
    - posix
    - linux
created: 2026-12-17T00:46:41.993336Z
---

Root cause (demonstrated): on Linux the kernel refuses symlink("", path) and symlinkat("", ...) with ENOENT before any file system code runs (ext4, tmpfs, xfs, btrfs; kernels 6.8 and 7.3.6). Our ln passes the operand through, so `ln -s "" name` fails. macOS accepts the same command.

Requirement: POSIX.1-2016 says ln -s acts as symlink(source_file, target); symlink() treats path1 only as a string and does not validate it; its ENOENT applies to path2. XBD 4.13 (pathname resolution) says an empty symbolic link either fails resolution with ENOENT or resolves to the directory containing the link. So refusing an empty target is a restriction the standard does not provide for. Operator ruling 2026-12-16: supporting it is conformance, not a faked link.

Change (smallest that conforms):
- ln: when the target is the empty string and the host refuses it, create a real symbolic link that stands for the empty link (a reserved target that can never exist), so resolution through it fails with ENOENT. Hosts that accept an empty target keep the native call.
- One shared helper in coreutils for "read link contents" that reports the stand-in as the empty string; used by every utility that shows or copies link contents (ls -l, find, cp -P/-R, mv across file systems, pax, readlink, stat, test/[ as needed). No utility keeps its own copy.
- Document the limit: a program outside the product sees a dangling link with the reserved target.

Tests: unit tests on Linux for ln -s "" (created, exit 0), resolution through it (ENOENT diagnostic from cat, cd, ls), ls -l / readlink showing empty contents, cp -P and pax round trip, a non-empty control, and no change on macOS. Then one diagnostic run of the 52 affected conformance purposes on a disposable Linux host before any formal run.

Not in scope: kernel patches, changes to the test suite, any behaviour keyed to a test.
