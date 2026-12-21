---
id: b0d78a4b22ca
kind: bug
title: 'Under bashy''s bash, test-shaping-hello-world.sh hangs in its EXIT cleanup after PASS: kill $! reaches neither the job carrier nor the exec-ed app serve'
seq: 4986
status: todo
priority: p2
labels:
    - shell
created: 2026-12-21T16:23:43.130996Z
---

Seen in the rc.59 gate (Sprint 950, gate host Linux lane, bashy 48a218fa). The shaping smoke printed 'PASS (27 checks)', then stayed in its EXIT trap for about 40 min. The script ran under the candidate's own bin/bash, because the gate driver put the candidate bin dir first on PATH and the shebang is '#!/usr/bin/env bash'. Evidence: script pid 1460721 in futex wait; children 'bash --bashy-job-carrier' (1461182) and 'bashy app serve --port 35492' (1461197), both alive; the temp dir was not removed, so cleanup had not finished (it runs kill "$serve_pid"; wait "$serve_pid"). Stopping app serve by hand let the script exit, rc 0. serve_pid is $! of '( cd ...; export ...; exec "$bin" app serve ... ) >log 2>&1 &'. The same shape in a minimal script does NOT hang under bin/bash, nor under GNU bash, so the trigger is something else in the full script (command substitutions and functions run before it). Classification: product (bashy's bash job control), exposed by the venue (candidate bash first on PATH). GNU bash runs this script without hanging. Next: reduce the full script until it stops hanging.
