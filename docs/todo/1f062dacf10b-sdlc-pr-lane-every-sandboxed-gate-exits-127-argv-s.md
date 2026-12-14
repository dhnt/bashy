---
id: 1f062dacf10b
kind: bug
title: 'sdlc PR lane: every sandboxed gate exits 127 — argv [sh -c RUN] lands after the bashy image ENTRYPOINT /bashy, which reads `sh` as a verb'
seq: 4356
status: done
priority: p1
labels:
    - sdlc
created: 2026-12-14T02:03:02.703561Z
assignee: codex-gpt6.2-sol
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-14T04:31:55.304592Z
closed_by: claude-opus5.5-s849
---

Root cause (S849 G4, 12-13; qiangli/bashy PR 26, lane ref 20261214T015847Z-pr-26-refused): the sdlc PR lane runs each gate as argv [sh, -c, RUN] (PRSandbox.shell default) through contain.BashyOCI, which appends argv after the image name with no --entrypoint. The bashy images (the lane image localhost/bashy-build:*, and the bashy-scratch release image) have ENTRYPOINT /bashy, so the container runs `/bashy sh -c RUN`; bashy treats `sh` as a verb and exits 127 "sh: command not found" (same on the dev box: `bashy sh -c true` -> 127). Inside that image /bin/sh -> /bashy exists and `/bin/sh -c` works, so the image is fine. Every gate of every PR fails 127 before running anything; the sdlc tests use a fake prRunContained so no test ran a real image. The ".bashy/shape-host state.json permission denied" line in the same output is noise (the repo tracks a .bashy dir; reproduced with an empty /work too). Fix where it lives: contain.BashyOCI passes `--entrypoint` set to argv[0] (or clears it), or sdlc defaults the shell to the image entrypoint form; add a test that builds the real argv for an image with ENTRYPOINT /bashy, and one real-image smoke on the gate host. Workaround available without code: `pull_requests.sandbox.shell: ["-c"]` in .bashy/sdlc.yaml (argv becomes `/bashy -c RUN`), but that ties the config to the entrypoint and is not a fix.
