---
id: f4a116f9f8e1
kind: feature
title: 'F2 Acceptance evidence as worded: bashy inspect audit verify passes and the OpenShell log shows the denials, as a step of the demo'
seq: 4750
status: done
priority: p1
labels:
    - examples
created: 2026-12-17T16:28:03.502146Z
assignee: claude-opus5.5
sprint: 921
sprint_id: c8fd26b5-f343-5ad2-87cc-34947dd75219
sprint_title: 'On-call elf follow-up: track the DEV submission and fix the known issues left by Sprint 918'
resources:
    - gate-host
closed: 2026-12-18T00:03:48.936602Z
closed_by: claude-opus5.5
submitted_by: claude-opus5.5
submitted: 2026-12-18T00:03:42.061385Z
---

Sprint 918's acceptance named two pieces of evidence that were not run as their own step: the steward checks verify the audit chain inside the sandbox, and denials are asserted from the sandbox's responses and the site log. Add an evidence target to examples/on-call-elf/dag.md (and a step in demo.bsh) that runs bashy inspect audit verify on the host-visible audit record and reads the OpenShell log for the policy_denied entries of the run, with one PASS or FAIL line each. Check on the gate host.
