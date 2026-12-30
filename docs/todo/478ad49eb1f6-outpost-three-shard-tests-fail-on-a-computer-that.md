---
id: 478ad49eb1f6
kind: task
title: 'outpost: three shard tests fail on a computer that runs its own Ollama'
seq: 1798146297
status: todo
created: 2026-12-30T00:57:50.856084Z
---

TestResolveShardAPIPortWithoutEndpoint, TestResolveShardOllamaURLWithoutEndpoint and TestRunShardTriggerWithoutEndpointRefuses (cmd/outpost) expect that no endpoint is found. They set OLLAMA_HOST and BASHY_OLLAMA_PORT, but an Ollama that answers on 127.0.0.1:11434 is still found. Seen 2026-12-29 on a test Mac at outpost 28247e5b9; with that port blocked for the test all three pass.
Fix, test only if possible: the probe of the default port can be replaced in the test, so that the result does not depend on the computer. For the next -dev.
Acceptance: the three pass with and without an Ollama on 11434.
