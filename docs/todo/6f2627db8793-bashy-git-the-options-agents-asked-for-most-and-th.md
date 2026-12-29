---
id: 6f2627db8793
kind: feature
title: 'bashy git: the options agents asked for most and that are still refused'
seq: 1798146257
status: todo
priority: p2
created: 2026-12-29T13:24:34.821315Z
---

Counted by Yara, 29 Dec 2026, from the recorded refusals of add, commit, status, diff, log, branch, tag, clone, fetch, pull and push: commit --allow-empty-message, --date, -C, -v (7 each); pull --rebase, clone and fetch --filter, clone --reference and --reference-if-able (2 each; yoke already reads the last two, bashy's command refuses them); --no-recurse-submodules, fetch --depth (1 each). Without a command name in the record: -f 27, -q 18, -u 11, -n 8. Way out until then: git --external=true. After rc.64; start with -q and -f on push, fetch, branch and tag, and the two that yoke already reads.
