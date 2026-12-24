---
id: dce90f06ba32
kind: test
title: 'bashy agentos: TestSkillHelpClassicSnapshots/sprint: human sprint --help differs from the classic golden'
seq: 4972
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T12:48:51.236119Z
closed: 2026-12-24T09:58:54.557797Z
---

Found 2026-12-21; fails on bashy main 76925b58 without any change, in a clean env (env -i) here, and in the gate-host Linux plain run, so it is not session-caused and not the sprint --commit flags (regenerating the golden from the classic rendering leaves it byte-identical). The test compares the human rendering (agent markers cleared) with the classic golden: 'skillhelp_test.go:102: human classic sprint changed'. Next: diff the human rendering against the golden to find the differing lines, then classify.
