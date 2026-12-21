---
id: 13b29471a778
kind: bug
title: 'macOS: a script with a HUP/TERM trap hangs in ''while read; done < <(...)'' under bashy and the drop-in bash (process-substitution FIFO never reaches EOF)'
seq: 5017
status: todo
priority: p1
labels:
    - shell
    - darwin
created: 2026-12-21T22:55:06.749845Z
---

rc.59 real-agent lane on the macOS dev box: scripts/test-shaping-hello-world.sh hung for 24 min right after mktemp, before any agent ran; lsof showed it blocked reading the process-substitution FIFO (sh-np-*, 356 bytes read). Minimal repro (hangs > 5 s, bash 3.2 and Linux finish at once): printf 'trap "exit 143" TERM\nwhile read -r v; do :; done < <(echo a)\necho done\n' > min.sh; bashy min.sh. Hangs with a HUP or TERM trap (an INT or EXIT trap alone does not); 'cat < <(echo a)' and $(...) do not hang. Hangs: installed rc.59 (fbace1c, cross-built), native dev build fbace1c, released rc.57 (cached), and the drop-in bash 14c66c82 (intermittently). Does not hang on Linux (rc.59, first rc.59 freeze 48a218f, the lane bashy, drop-in bash). Classification: product defect in the shell engine on darwin, pre-existing (at least rc.57). Likely area (to confirm): the read loop's FIFO opener or EOF handling when signal handling is installed for HUP/TERM (signal.Notify interplay with the in-process process-substitution writer on kqueue). Fix with a darwin test of the repro. Impact: any user script on macOS with a TERM trap and a read loop over a process substitution; it also blocked the release's real-agent lane harness until it ran under /bin/bash.
