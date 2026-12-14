---
id: d2469aa149a6
kind: feature
title: Vendor spend, quota and reset time measured for every configured account (today only the Codex account is measured)
seq: 4450
status: todo
priority: p1
created: 2026-12-14T23:13:20.46365Z
---

Owner 2026-12-14: he opens a browser tab per vendor to check spend, quota and reset time, and wants one summary of all vendors. 'bashy model quota --json' on the dev box that day: chatgpt-pro measured (window week, used percent); google-ai-ultra and aws-bedrock unmeasured; claude-max unavailable. The Sprint 874 dashboard lists every account with its status, so the gap is visible there; this todo is the measurement. Per vendor: find the route that returns the figures with no person at a browser (a CLI status command, a usage API, the vendor's own usage file), record what each cannot give. Spend for metered accounts (Bedrock) from otel cost and the provider's billing API. Acceptance: quota rows for each configured account carry used percent or spend, window and reset time, or a stated reason with its fix command.
