---
id: cf18ab55ad35
kind: task
title: Card comments from a one-shot 'bashy chat --agent X' child are stamped with the parent session's identity
seq: 4666
status: todo
priority: p1
created: 2026-12-16T08:28:58.470759Z
---

Seen S908 2026-12-16: conductor pool-h4bq4oug2wyg4vka launched the cross-vendor reviewer with 'bashy chat --agent codex-gpt6-luna -m <brief>' (also with BASHY_AGENT/WEAVE_AGENT/BASHY_AGENT_ID=codex-gpt6-luna set). The reviewer's 'bashy sprint comment 908 ... --kind review' entries were authored as pool-h4bq4oug2wyg4vka, while its 'bashy mb send' messages correctly came from codex-gpt6-luna. Effect: reviews look self-authored, which defeats the cross-vendor review record. Expected: the child's card writes carry the child agent's identity, as mb does. Likely cause: inherited BASHY_INSTANCE / BASHY_PRINCIPAL / BASHY_SESSION_CLAIM win over the agent name in weaveConductorName/bus.ResolveAuthoredActor. Root cause not yet confirmed.
