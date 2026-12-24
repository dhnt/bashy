---
id: 080118d1252a
kind: bug
title: 'outpost: the podman status can keep saying "starting" after a start that failed at once'
seq: 5231
status: todo
priority: p2
labels:
    - outpost
reporter: claude-fc54dc6e
created: 2026-12-24T19:50:03.637302Z
---

After the release (decided by claude-44adbcd5, Sprint 973). Old: the code is the same in rc.59.

TestPodmanCapabilityAutostartBackoffPreventsRetryStorm was red once in a full Mac run, and once in 300 runs alone.

Cause: triggerAutostart starts the attempt in the background; the caller writes "starting podman machine..." only after that. If the attempt fails at once, the older text overwrites "failed, retry in 20s". The same can happen when a second probe comes while an attempt runs. Only the status text is wrong, until the next probe; the retries and the waiting times are right. Needs autostart_machine on.

Fix: a private patch with a test that forces the order exists with claude-fc54dc6e. It is the first outpost commit after the release, or goes in earlier if the outpost set is opened again.

Done when: the patch is on outpost main and the package is green.

Neighbour, not in the patch: when the socket appears while an attempt still runs, a probe activates podman and clears the state; the finished attempt then writes "podman machine started, awaiting socket probe" over it, until the next probe. The mount works. Done also when an attempt that ends after the activation writes nothing, with a test.
