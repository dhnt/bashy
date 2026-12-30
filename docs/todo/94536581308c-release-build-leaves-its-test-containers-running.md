---
id: 94536581308c
kind: bug
title: Release build leaves its test containers running
seq: 1798146342
status: todo
priority: p2
created: 2026-12-30T18:34:18.342606Z
---

Seen on the Linux build host on 2026-12-30: about 90 podman processes (podman and conmon) started by release builds are still there, the oldest more than nine days; their working folders (the temporary build folders) are already deleted. Cause not looked at yet: the build's container step starts containers and does not wait for or remove them. Done means: the step stops and removes its own containers also on failure; a test sees none left. Clean the existing ones only after a check that they belong to finished builds.
