---
id: 6df5228330f5
kind: task
title: 'Contribution reviewer: a recurring story in which an agent checks pull requests to the bootcamp folder'
seq: 1798146343
status: todo
priority: p2
created: 2026-12-30T18:42:22.302082Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Owner, 2026-12-30. Example gh-issue-auto-reviewer in dhnt/examples. Entry bar as Bash# guards (no AI): pull request from a fork; account one year old and active, otherwise it waits for the owner; only text entries in one folder; no secret; one open request per person. The first 10 text entries need the owner's yes, afterwards they merge by themselves; anything that runs or changes rules always needs the owner's yes. The reading agent runs only in a container (bashy oci) without keys; a separate script checks again and merges the exact checked commit. Nothing from a pull request is run. Fake-attack tests pass before it is opened. Starts after faaf1b97efa9 is reviewed. Prior art: GitHub fork approval for first-time contributors, Security Lab on pull_request_target, auto-merge bound to checks.

Correction, owner, 2026-12-30: OpenShell is not missing. Owner: "we have implemented openshell with openclaw combon for oncal elf demo - but is oci is good, use bashy oci is preferred". So bashy oci is the choice for the reading agent; OpenShell is the proven alternative, not a prerequisite. Prior art: Sprint 918, example on-call-elf (tag openclaw-challenge-2026 of dhnt/bashy), OpenShell v0.1.12 on the podman of bashy oci. To carry over from it: a container alone does not limit which sites the agent can reach, and the reading agent still needs a model. In the elf the gateway outside held the model key and allowed only listed addresses. With bashy oci this must be solved and tested: the model key stays outside the container, and only the model can be reached from inside. If that cannot be shown with bashy oci, tell the owner before using OpenShell.
