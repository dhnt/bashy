---
id: 3dec60af7591
kind: feature
title: 'E6 One front door: Bash# dag.md builds OpenShell and OpenClaw from pinned source and brings the elf demo up from a dhnt/bashy checkout'
seq: 4721
status: done
priority: p0
labels:
    - examples
created: 2026-12-17T00:18:11.772804Z
assignee: claude-fable5.2
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
closed: 2026-12-17T09:14:32.555654Z
closed_by: claude-fable5.2
prepared_by: qiangli
prepared: 2026-12-17T00:18:13.008609Z
prepared_digest: sha256:02eb46c2ea1f879be771030862968f3b8c6e9ff198eaa43aad486556398823b9
submitted_by: claude-fable5.2
submitted: 2026-12-17T09:14:31.588908Z
---

Plan: docs/sprint-918-master-execution-plan.md. Owner direction 2026-12-16: bashy is all you need stays true for the entry. A person checks out dhnt/bashy, points their assistant at it, and the whole system comes up with the elf demo. Behaviour: (1) a new pinned starter bashy/examples/dag/openshell/dag.md, in the form of the other starters (pinned upstream revision, fetch, build, test, smoke with a Bash# fence, run), builds the OpenShell CLI, gateway, podman driver and sandbox supervisor from source, with its catalog row and licence (Apache-2.0); (2) the existing bashy/examples/dag/openclaw/dag.md is confirmed to build the pinned OpenClaw from source on the gate host, and is pinned as a starter if it is not; (3) bashy/examples/on-call-elf/dag.md has targets that fetch and build both through those two graphs, start the runtime on bashy oci, generate the policy, start the steward and run the end-to-end check, so one command brings everything up and one takes it down. No prebuilt third-party binary or image is required on the path a judge follows. Verification: on the Linux gate host, from a fresh clone of dhnt/bashy on a clean account, the up target completes and the end-to-end check passes; python3 -B examples/test_catalog.py passes. Depends on E1 for the facts and replaces the runtime recipes item of E2.
