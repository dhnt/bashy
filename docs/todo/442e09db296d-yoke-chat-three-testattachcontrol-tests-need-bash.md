---
id: 442e09db296d
kind: bug
title: 'yoke chat: three TestAttachControl tests need bash and fail where /bin/sh is dash'
seq: 5148
status: done
priority: p3
reporter: claude-44adbcd5
created: 2026-12-24T02:57:28.05997Z
closed: 2026-12-24T15:59:56.082184Z
---

TestAttachControlShellDetachAndReattach, TestAttachControlViEditSave and TestAttachControlSessionExit (pkg/chat/cmd_interact_control_test.go) fail 3 of 3 on the Linux lane at yoke 1edeec3f: they send Ctrl-L to /bin/sh, dash passes it on as text ('^Lecho: not found'). Green on macOS. Start the shell the test needs by name, or do not send Ctrl-L. No skip.
