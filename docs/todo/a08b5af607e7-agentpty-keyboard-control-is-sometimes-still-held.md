---
id: a08b5af607e7
kind: bug
title: 'agentpty: keyboard control is sometimes still held right after release (TestPTYKeyboardTwoClientsCompete)'
seq: 5144
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T01:58:13.17029Z
---

TestPTYKeyboardTwoClientsCompete (yoke pkg/agentpty) fails now and then: "bob acquire after release: keyboard control is held by alice" (control_keyboard_test.go:216). Seen 2026-12-23 on yoke 1edeec3f, 1 of 2 full package runs on macOS, with another package run beside it. Cause not known yet. First question: does release return before the server has dropped the holder (a product race, a person taking over would be refused for a moment), or does the test not wait for the reply? Done when the cause is recorded and 50 runs under load are green.
