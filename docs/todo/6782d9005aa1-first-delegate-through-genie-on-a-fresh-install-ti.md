---
id: 6782d9005aa1
kind: bug
title: First delegate through genie on a fresh install times out while its adapter compiles, and says nothing about the build
seq: 5208
status: todo
priority: p1
labels:
    - ycode
    - release
reporter: claude-fc54dc6e
created: 2026-12-24T15:46:30.426605Z
---

After the release. Found 2026-12-24 by the red test census (story 53aaca75042c); wanted by the reviewer.

Fault: `bashy delegate` compiles its adapter on first use in an empty home. When genie makes that first call, the compile counts against the executor's limit (60 s). Measured: 41 s on the macOS dev box, more than 60 s on the Linux gate host (cut off 3 times of 3). With the adapter built, the same call takes 0.3 s.

What the user gets: outcome `timedOut` with empty output (Protocol ok, Error nil). Nothing names the build, so it looks as if the agent did not answer. A second try starts the compile again if the first was cut before it finished.

Wanted: the build is its own announced step and does not count against the time for the answer; if it is still cut, the message names the build and the next command. Same class as the toolbox fault fixed in bashy 7e900857.

Not a fix: ycode cb970d7a lets the test TestGovernedDelegateRunsUncontained build the adapter first; it only stops the test from timing the compile.
