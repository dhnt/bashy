---
id: bf1e180be80c
kind: feature
title: 'The built-in guide tells agents: when bashy git refuses, the system git may be used for that call (--external=true)'
seq: 1798146317
status: todo
priority: p1
labels:
    - rc.66
created: 2026-12-30T10:00:40.139667Z
sprint: 997
sprint_id: 198307fa-c116-54cd-8718-04b1a873bf51
sprint_title: Release v1.0.0-rc.64
---

Owner, 30 December: 'just need to inform agents if built in git failed, the system version can be used'. Every refusal says so already (git --external=true ... runs the system's git; tried: rebase, cherry-pick, revert, bisect, add -p, gc, an unknown option). Missing: one sentence in the guide (skills/bashy), with the limits: a Git must be installed, bashy's protections do not apply to that call, bashy never switches by itself. The guide names rebase as a step before a push, which bashy git does not serve: name the form that works. Umbrella CLAUDE.md 'Bashy's own tools stay' says a refusal does not send the caller to the system tool: add the owner's exception for git. No setting, no other change.
