---
id: 44a7a6124477
kind: test
title: 'bashy agentos: e2e tests that fail in every venue (self-shaping, today acceptance, tool shortcut)'
seq: 4978
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T13:18:06.123548Z
closed: 2026-12-24T15:59:49.330458Z
---

Found 2026-12-21 classifying Sprint 949 story 2c0c0c11 (bashy internal/agentos at 76925b58/255cbeeb); not caused by the agent session: fails in a plain environment too. Fail on macOS (live and plain) and on the Linux lane. TestSelfShapingE2E (e2e_self_shaping_test.go:552): green lane = &{SchemaVersion:bashy-sdlc-v1 ... HeadSHA:...}. TestTodayAcceptance (today_acceptance_test.go:289): the fixture owner could not approve the Apps connection: exit status 1. TestToolShortcutE2E (toolshortcut_e2e_test.go:512): bashy chat steer codex PING did not finish within 15s. Read each and classify.
