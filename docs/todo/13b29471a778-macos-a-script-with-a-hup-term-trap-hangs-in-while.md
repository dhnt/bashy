---
id: 13b29471a778
kind: bug
title: 'macOS: a script with a HUP/TERM trap hangs in ''while read; done < <(...)'' under bashy and the drop-in bash (process-substitution FIFO never reaches EOF)'
seq: 5017
status: done
priority: p0
labels:
    - shell
    - darwin
created: 2026-12-21T22:55:06.749845Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 5
closed: 2026-12-24T03:00:29.907039Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:43.387316Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: the minimal script still hangs on macOS (stopped after 8 s). Find and record the cause before the fix. Same sealed gate run as 08ac3811bf5d.

## Original

rc.59 real-agent lane on the macOS dev box: scripts/test-shaping-hello-world.sh hung for 24 min right after mktemp, before any agent ran; lsof showed it blocked reading the process-substitution FIFO (sh-np-*, 356 bytes read). Minimal repro (hangs > 5 s, bash 3.2 and Linux finish at once): printf 'trap "exit 143" TERM\nwhile read -r v; do :; done < <(echo a)\necho done\n' > min.sh; bashy min.sh. Hangs with a HUP or TERM trap (an INT or EXIT trap alone does not); 'cat < <(echo a)' and $(...) do not hang. Hangs: installed rc.59 (fbace1c, cross-built), native dev build fbace1c, released rc.57 (cached), and the drop-in bash 14c66c82 (intermittently). Does not hang on Linux (rc.59, first rc.59 freeze 48a218f, the lane bashy, drop-in bash). Classification: product defect in the shell engine on darwin, pre-existing (at least rc.57). Likely area (to confirm): the read loop's FIFO opener or EOF handling when signal handling is installed for HUP/TERM (signal.Notify interplay with the in-process process-substitution writer on kqueue). Fix with a darwin test of the repro. Impact: any user script on macOS with a TERM trap and a read loop over a process substitution; it also blocked the release's real-agent lane harness until it ran under /bin/bash.

Supervisor decision (2026-12-21): KNOWN LIMIT for rc.59 (release notes, with the minimal repro). SECOND story of sprint 952, right after 08ac3811; both are shell engine fixes that must land before the certification freeze. The code cause is not yet identified: the story starts by finding it (where the read loop's FIFO open/EOF interacts with HUP/TERM signal handling on darwin), records it here, then fixes it with a darwin test of the minimal repro and runs the sealed Bash gate in both modes.
