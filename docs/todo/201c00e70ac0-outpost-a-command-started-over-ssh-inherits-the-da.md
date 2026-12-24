---
id: 201c00e70ac0
kind: bug
title: 'outpost: a command started over ssh inherits the daemon''s open descriptors'
seq: 5157
status: done
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T05:29:23.644868Z
closed: 2026-12-24T05:34:25.448505Z
---

GitHub issue: qiangli/outpost 7. Checked 2026-12-23 at outpost main 7436e0c with a test on the spawn code (internal/agent/shell): files opened by Go do not leak, but every descriptor without close-on-exec does (a dup, and one placed at 42, were both seen by the child), over the exec path and the pseudo-terminal path. Nothing guards against it.
Wanted: one guard where the child is started, so that exec, pty, sftp and forwarding children get 0, 1, 2 and nothing else. For example mark every descriptor above 2 close-on-exec under syscall.ForkLock just before the start; do not close descriptors in the daemon. Find which daemon descriptors lack the flag and fix those at their source as well. Test: plant such a descriptor, list the child's descriptors on both paths, require only the standard three. State what holds on Windows.

## Resolution

Outpost main dde48415382955f99670a2b99729410a6e8ae930. The exec and PTY probes both inherited two extra descriptors before the fix. Afterward only 0, 1 and 2 reached each child and the parent retained its files. Three local runs passed with the lifecycle tests. Independent review passed five runs on macOS and Linux with 24 concurrent commands, planted descriptors 9, 42 and 148, standard streams, exit status and terminal coverage.

SFTP and forwarding run in process. No additional inheritable descriptor source was found in daemon code. Windows uses the Go handle allowlist for exec and disables handle inheritance for ConPTY. Windows cross-compilation passed, without a Windows runtime test.
