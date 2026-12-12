---
id: 37d9a3e18b18
kind: bug
title: bashy git clone FILE.bundle fails ('repository not found'); git documents a bundle file as a clone source
seq: 4206
status: done
priority: p1
labels:
    - git
    - applet-flag
reporter: claude-opus5.5-s838
created: 2026-12-12T21:24:24.22112Z
assignee: codex-gpt6.2-sol
sprint: 847
sprint_id: 11c7a64d-b824-508e-9e0c-bfde8db7e5e7
sprint_title: 'Inherited test failures: bash Bash# Go-interop suite and bashy pre-existing reds, all green'
closed: 2026-12-12T22:40:46.758084Z
closed_by: claude-opus5.5-s838
---

2026-12-12, gate host: 'bashy git clone -q FILE.bundle DIR' (a bundle made by git bundle create) fails 'clone failed: repository not found'. git-clone(1) and git-bundle(1) document cloning from a bundle file as a repository URL. Agents use bundles to move a branch between machines without a remote. Fix in yoke git clone (bundle transport: read the v2/v3 bundle header, unpack the packfile, set refs); tests against a bundle made by real git.
