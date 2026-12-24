---
id: ce328d78eb31
kind: bug
title: 'yoke TestNativeAgentsRenderUnchangedBesideBedrockSeeds fails: opencode launch env now carries XDG_DATA_HOME=$HOME/.local/share/bashy-managed'
seq: 5058
status: done
priority: p2
labels:
    - test
    - yoke
created: 2026-12-22T12:51:25.685812Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:01:00.759053Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:46.953803Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: still fails. Decide whether the added XDG_DATA_HOME is intended, and fix that side.

## Original

Fails on yoke origin main at be70572a and 9d3a3f2e (2026-12-22, dev box, GOWORK=off go test ./pkg/agentlaunch/ -run TestNativeAgentsRenderUnchangedBesideBedrockSeeds).

bedrock_test.go:185: opencode-glm-5.3 env = [OPENCODE_DISABLE_AUTOUPDATE=1 OPENCODE_DISABLE_SHARE=1 DO_NOT_TRACK=1 XDG_DATA_HOME=$HOME/.local/share/bashy-managed], want exactly the first three.

Root cause: not yet recorded. The test asserts native agents render UNCHANGED beside the Bedrock seeds; something added XDG_DATA_HOME to opencode's launch env. Find that commit (git log -S XDG_DATA_HOME in pkg/fleet/baseline/tools/opencode.yaml and pkg/agentlaunch) and decide: intended managed-data isolation (update the test's expectation, citing the commit) or an unintended leak into native launches (product defect).

Done when: cause recorded here; the test passes on the dev box and the Linux gate lane; go test ./pkg/agentlaunch/ shows no other change by name.
