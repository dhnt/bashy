---
id: a6fbca3e284d
kind: test
title: Bash gate fixture histexpand loses the process-substitution line under host load (second sighting; fixture timing budget, not the product)
seq: 5010
status: done
priority: p2
labels:
    - bash-gate
created: 2026-12-21T22:02:12.219837Z
closed: 2026-12-27T00:54:16.628837Z
---

Second failure of the same signature under load: 2026-11-22 (todo 4e88e4a2, mode 1) and 2026-12-21 rc.59 re-freeze b19dc50c (bashy fbace1c4, mode 0). Retained comparison both times: histexp.right first diff at line 202, want "echo a", got "b" (histexp4.sub, cat < <(echo !!)). 12-21: failed run 0.195 s while the gate host ran dag test, e2e, shape judge and builds in parallel (load average near 28); isolated sealed repetitions at fbace1c4 in mode 0: PASS 0.099 / 0.104 / 0.186 s, mode 1 PASS; the shell's executable .text is byte-identical (8ee93dc5...) to the 86/86 binary at 0fbc16a2. Classification: test/venue timing (the fixture's process-substitution output races the next line under scheduling pressure); no product input changed. Fix direction: run the sealed gate alone on its host (release rule since rc.59), and look at whether the runner can give this fixture a quiet slot or a retry-free ordering guard; never a skip or a baseline change.

## Corrected root cause (2026-12-26)

**Product defect, not host load.** The earlier classification (venue or
timing) was wrong. A process substitution runs beside the command it belongs
to, and both asked the history reader about the same line. When the
substitution of `cat < <(echo !!)` was first, it replayed the whole line into
its own pipe and the output was lost; history expansion could also stay off
for the rest of the script. Load only changed how often this happened.

Evidence: GNU `histexp4.sub` run alone, both modes, same host and load: 207
of 4000 runs wrong with bash 3d7da51d, 0 of 4000 with the fix. A test that
forces the order fails before the fix and passes after, also with the race
detector. Fixed by bash e60860c3 (`interp/history.go`), found by the rc.63
Bash gate.
