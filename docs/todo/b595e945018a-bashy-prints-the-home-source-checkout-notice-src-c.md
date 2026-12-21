---
id: b595e945018a
kind: bug
title: 'bashy prints the home source checkout notice (''src: checkout stays ... working tree is not clean'') on stderr on every invocation'
seq: 5019
status: todo
priority: p2
labels:
    - shell
created: 2026-12-21T23:39:44.322957Z
---

rc.59 QA, Windows QA host after the upgrade: the flat ~/.bashy/src/bashy keeps a person's uncommitted change (correctly not discarded), and from then on every bashy invocation prints the 'src: checkout stays at ... working tree is not clean ... mkdir -p ... && mv ...' notice on stderr (seen on bashy podman, bashy oci run, every command over outpost SSH). Scripts that merge streams (2>&1) then see an extra line: the tier-smoke tier 3 run probe failed on it until it compared stdout only. Classification: product (notice frequency). Fix direction: say it once per session or when the person runs a src/self command, and keep it in bashy self heal / doctor output; never on every unrelated command.
