---
id: 7e1abd2f1fbb
kind: task
title: Pack judge fails two points when it is started from an agent session
seq: 1798146373
status: todo
created: 2026-12-30T21:14:49.031347Z
---

shapeware/yoke-pack/judge.sh on a Mac below an agent program: TestYokePackGuards/GEMINI_CLI and /claim fail (the caller is recognised by its process tree, not by the variables of the test). Same on rc.66 and rc.67; green on Linux without an agent. Test defect: the test must set the caller in a way the process tree does not override, or say plainly that it needs a shell without an agent.
