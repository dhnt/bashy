---
id: 29002e5b7ae8
kind: bug
title: 'bashy agentos: front-door verb ''directory'' is listed by bashy commands but has no synopsis (TestAllListedCommandsAreSupported, TestVerbSynopsisCoversEveryVerb)'
seq: 4969
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T12:48:50.419165Z
closed: 2026-12-24T09:58:56.545847Z
---

Found 2026-12-21 classifying 2c0c0c11; fails in a plain environment too (gate-host Linux lane, bashy 76925b58) and in a live agent session, so it is not session-caused. commands_supported_test.go:53: front-door verb "directory" is listed by `bashy commands` but has no synopsis (usually means no dispatch handler). commands_test.go:177: verb "directory" has no synopsis in verbSynopsis. Find the commit that listed 'directory' without a synopsis or handler, then classify (missing synopsis vs a verb listed by mistake).
