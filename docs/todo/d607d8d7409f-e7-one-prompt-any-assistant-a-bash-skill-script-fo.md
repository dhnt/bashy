---
id: d607d8d7409f
kind: feature
title: 'E7 One prompt, any assistant: a Bash# skill-script for the elf demo and one short prompt, verified with codex, claude, agy, muse, opencode and openclaw'
seq: 4722
status: done
priority: p1
labels:
    - examples
created: 2026-12-17T00:18:46.434966Z
assignee: claude-fable5.2
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
closed: 2026-12-17T16:13:03.219953Z
closed_by: claude-fable5.2
prepared_by: qiangli
prepared: 2026-12-17T00:18:46.951368Z
prepared_digest: sha256:47a63c7690a856ec3fa46463ef77b7f5dc9d2a0cc4d6b970b4b908953964080d
submitted_by: claude-fable5.2
submitted: 2026-12-17T16:13:02.240867Z
---

Plan: docs/sprint-918-master-execution-plan.md. Owner direction 2026-12-16: anyone using these tools should have the elf up quickly. Depends on E6 (everything runs from one dag). Behaviour: (1) a Bash# skill-script in bashy/examples/on-call-elf that runs the demo end to end (up, ask, the denied restart, the approval, the retry, the hard denials, the evidence, down) and prints each step; (2) one short prompt, stated in the README, that a person gives their assistant in a dhnt/bashy checkout; the assistant needs nothing beyond that prompt and the checkout. Verification: on the Linux gate host, the prompt is given unchanged to each of codex, claude, agy, muse, opencode and openclaw, launched headless through bashy, and each brings the elf up and the end-to-end check passes; a per-tool row records pass, or the exact step that failed and why. A tool that cannot be launched on the gate host is recorded as not run with the reason, never as passed. Runs once, after E6 is green, one tool at a time.
