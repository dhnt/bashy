---
id: 6de91b97c744
kind: bug
title: 'feedback: a locally filed panic or self-heal item carries no code location, because local filing reuses the hub-redacted cause (only a fixed diagnostic vocabulary survives; pkg.Func becomes <host>)'
seq: 4371
status: todo
priority: p2
labels:
    - feedback
created: 2026-12-14T06:46:29.277148Z
---

Found 2026-12-13 by the Sprint 851 end-to-end test (yoke pkg/shape TestAutonomousLoopEndToEnd): the front-door panic signature (type + top function names, S851.1) is redacted by yoke pkg/feedback redactCause to '<host> <host> <host>', since any dotted token reads as a host name and any other word outside the diagnostic vocabulary becomes <redacted>. Redaction is right for what goes to the hub. Locally, the fix agent's research then has only the verb and the class to search with. Proposal: keep a local-only stack signature (function names, no paths or arguments) in the local filing path (feedback fileLocal) while the hub record stays redacted. This touches the privacy boundary, so it is planned on its own, not inside the 851 MVP. Dedupe is unaffected (signature = verb + class + version).
