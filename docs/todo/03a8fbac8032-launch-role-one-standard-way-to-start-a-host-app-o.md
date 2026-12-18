---
id: 03a8fbac8032
kind: feature
title: 'launch role: one standard way to start a host app or the browser, on macOS, Windows and Linux'
seq: 4798
status: todo
priority: p1
created: 2026-12-18T17:44:21.076335Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
depends:
    - 6e91c72e355d
points: 3
---

Contract first: the launch role is asserted in bashy/docs/service-rod-contract.md by story 6e91c72e355d. Request: a target (an http or https address, a file, or an app link such as facetime:) and what opens it (system default, a named browser, a named app). Providers: one system opener for each of macOS, Windows and Linux, and a fake for tests; bashy browser and bashy viewer may provide 'show it in bashy's own window'. Rules: the target is passed as an argument, never through a shell; only http, https and the schemes that registered rods declare are accepted; a host with no desktop answers unavailable with the fix and returns the link as data. First callers: bashy open --launch (story bc41aabac29a) and bashy meet jump (story 4cb29b349729). The places that call the system opener by hand today (meet, ask, kb, browser, google, toolbox, record) are not changed in this sprint. New code is Go. Verify: service-door test with the fake provider; each refusal case; no real desktop needed. Plan: docs/plan-apps-bridge-and-bashy-uri.md (owner, 2026-12-18).
