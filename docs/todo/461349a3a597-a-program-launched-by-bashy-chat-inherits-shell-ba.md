---
id: 461349a3a597
kind: bug
title: 'A program launched by bashy chat inherits SHELL=bashy; a tool that runs its helper with SHELL -c then fails silently (OpenShell sandbox create: exit 255, no message)'
seq: 4747
status: done
priority: p2
labels:
    - fleet
created: 2026-12-17T12:05:25.680779Z
assignee: claude-opus5.5
sprint: 921
sprint_id: c8fd26b5-f343-5ad2-87cc-34947dd75219
sprint_title: 'On-call elf follow-up: track the DEV submission and fix the known issues left by Sprint 918'
resources:
    - gate-host
closed: 2026-12-18T00:04:07.274252Z
closed_by: claude-opus5.5
submitted_by: claude-opus5.5
submitted: 2026-12-18T00:03:44.153437Z
---

Found 12-17 in Sprint 918 E3 on the Linux gate host. bashy chat --agent elf launched a wrapper that runs 'openshell sandbox create ... --no-tty -- CMD' (OpenShell v0.1.12). Under chat it exited 255 at once with no error text; the same command run directly worked. Bisect under chat: resetting only SHELL to /bin/sh fixed it; removing the BASHY_* variables, TERM or PATH did not. Under chat SHELL was the installed bashy; in a login shell it was /bin/bash. OpenShell connects to the sandbox through a helper that it runs with the SHELL variable (the usual OpenSSH ProxyCommand behaviour). Not yet known: which construct in that helper command bashy -c rejects; that is the root cause to find first (run the helper line under bashy -c and under sh -c and compare). Then decide: fix the bashy -c gap (bashy is a bash drop-in, so this should work), and consider whether a launched agent tool should inherit SHELL=bashy at all. Worked around in the example only: examples/on-call-elf/steward.sh sets SHELL=/bin/sh for its OpenShell calls (bashy 49fbdb4c).
