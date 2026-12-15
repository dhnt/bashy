---
id: 04c4f5d37d5c
kind: bug
title: 'bashy skills: TestDeskSkillDocumentedVerbsValid fails under the umbrella go.work (examples/desk/notepad not in main module)'
seq: 4471
status: todo
priority: p2
labels:
    - test
reporter: claude-fable5.2
created: 2026-12-15T13:44:02.291195Z
---

Seen 2026-12-15 on the dev box at bashy 93d1bca7, running go test ./skills/... from ./bashy under the umbrella go.work: every --dry-run verb on notepad and viewer fails with 'main module (github.com/qiangli/bashy) does not contain package github.com/qiangli/bashy/examples/desk/notepad'. Not traced; not run with GOWORK=off or on the previous commit, so venue versus product is open. Unrelated to the docs-only change being checked at the time.
