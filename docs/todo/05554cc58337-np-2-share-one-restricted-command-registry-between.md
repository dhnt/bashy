---
id: 05554cc58337
kind: feature
title: NP.2 Share one restricted command registry between shell and MCP
seq: 5100
status: done
priority: p1
created: 2026-12-23T11:42:04.784028Z
assignee: codex-gpt6-astra
sprint: 960
sprint_id: fb56a752-a0da-5c9c-aeb0-441c432b0155
sprint_title: Named command profiles for restricted Bashy sessions
closed: 2026-12-23T17:18:07.043655Z
closed_by: agy-gemini4-carbon
submitted_by: codex-gpt6-astra
submitted: 2026-12-23T17:10:17.127859Z
---

Expose the S945.41 typed operations through a restricted shell entrypoint. Reuse named profile and workspace checks. Limit navigation to ls, cd and pwd. Reject arbitrary script execution and preserve the unprofiled shell. Test parity over both transports.
