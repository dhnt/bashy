---
id: bfdd5763e04e
kind: bug
title: 'bashy git refuses documented git flags agents use: -F, --ff-only, --tags, -q, --sort, --get'
seq: 4806
status: done
priority: p0
labels:
    - agents
created: 2026-12-18T18:45:45.264065Z
closed: 2026-12-18T18:50:25.502337Z
---

Owner rule (agents are the customer): an applet refusing a flag that is legitimate for the real tool is a p0 product defect; fix the applet with a test per flag against git's documented behaviour. Tally from ~/.bashy/wishes/flags.jsonl on 2026-12-18 (refusals by bashy git): -F 22 (git commit -F FILE / tag -F), --ff-only 13 (git merge/pull --ff-only), --tags 7 (fetch/push/describe --tags), -q 6, --sort 5 (git tag/branch --sort), --get 4 (git config --get). First step: from the wish records find the exact subcommand per flag, reproduce with bashy git, then implement in yoke git/ (exec_*.go argv handlers) or route to host git as the documented fallback. Found while triaging the needs-you intake (Sprint 926 close-out).

Fixed 2026-12-18 in bashy 8fd3574f: commit -F/--file, config --get, merge and pull --ff-only, fetch --tags, push --tags (test TestGitAgentFlags; all TestGit* pass). Not changed: --sort already works on git tag; -q on status/log is not a parse refusal (status has no -q in git; log -q is answered by the engine with the --external host-git hint).
