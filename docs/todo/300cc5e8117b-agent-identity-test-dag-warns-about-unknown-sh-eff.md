---
id: 300cc5e8117b
kind: task
title: Agent identity test DAG warns about unknown sh effects
seq: 4823
status: todo
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:13:48.697505Z
parent: 93b2de720fd6
depth: 1
---

On Bashy 2c73f8a3 the agent-identity test target runs sh ./judge.sh and emits an effect cap warning for unknown sh alongside a passing 29/29 verdict. Check classification and the declared effects without weakening enforcement.
