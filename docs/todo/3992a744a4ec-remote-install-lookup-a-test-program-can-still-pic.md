---
id: 3992a744a4ec
kind: task
title: 'Remote install lookup: a test program can still pick the installed bashy (remote.go findLocalBinaryForHost)'
seq: 1798146357
status: todo
created: 2026-12-30T19:33:16.608151Z
---

Found by the reviewer of 4e9bcc259caa. internal/agentos/remote.go findLocalBinaryForHost maps any .test binary to the installed bashy by PATH lookup; remote_test.go runs it. Same fault class as 4e9bcc259caa; needs changed tests and a built stand-in.
