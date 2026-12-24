---
id: 092db0aec0c3
kind: bug
title: Process substitution leaves its named pipe behind when nobody opens it (macOS)
seq: 5218
status: todo
priority: p1
labels:
    - sh
    - macos
created: 2026-12-24T18:29:59.985321Z
---

After the release. Old, not new in rc.60: the installed bashy and the rc.60 candidate behave the same.

On macOS `<(cmd)` is a named pipe `sh-np-<hex>` in TMPDIR. It is removed when a reader opens it. When nobody does, it stays for ever.

Left behind, 1 pipe each: `true <(echo hi)`, `/usr/bin/true <(echo hi)`, `echo <(true)`, `x=<(echo hi)`, `f(){ :; }; f <(echo hi)`; also when the shell is killed. Not left: `cat <(echo hi)`, also with a later `exit 3`.

Effect: the dev Mac's temp folder held 117000 of them, which made every program that lists that folder slow (see the dbstore todo of the same day).

Done when: the shell removes its own unopened pipes at the end of the command, or at the latest when it exits; one test per case above in an empty TMPDIR; a kill may still leave one. See also 61f551f50624.
