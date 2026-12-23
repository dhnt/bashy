---
id: 86cbd4006208
kind: test
title: Restore fake approval setup for the Google agent-mail CLI test
seq: 5119
status: todo
priority: p2
created: 2026-12-23T19:40:27.558707Z
---

At Bashy ad37dfb4, examples/google/test_cli_wrapper.py test_agent_mail_round_trip fails at approve delegate without human authority. Reproduce with bin/bashy and Go available. Use fake authority and preserve the approval guard. Separate from the Meet loopback acceptance.
