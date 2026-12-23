---
id: 2b29197171c3
kind: bug
title: 'Repeated log lines on every agent start: ''telemetry on'' and ''missing subscription plan limit metadata'''
seq: 5126
status: todo
priority: p2
labels:
    - agent-output
created: 2026-12-23T22:09:39.396466Z
---

Seen 2026-12-23 in one bashy zcode run: 'bashy: telemetry on -> ...' printed nine times and 'WARN llmbudget: missing subscription plan limit metadata; allowing model=...' seven times. They bury the line that matters.

Print the telemetry line at most once per command a person or agent started, not once per child process. Warn once per plan, and say how to fix it (which setting supplies the limit), or drop to debug level when nothing needs doing. Test both by counting lines in one agent start with a fake vendor.
