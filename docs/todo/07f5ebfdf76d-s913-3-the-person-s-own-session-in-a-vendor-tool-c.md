---
id: 07f5ebfdf76d
kind: bug
title: S913.3 The person's own session in a vendor tool can use the team verbs; the refusal names a fix that works
seq: 4692
status: done
priority: p0
labels:
    - identity
reporter: claude-fable5.2
created: 2026-12-16T17:48:19.969443Z
assignee: pool-l7ibuf4k4upz4ao6
sprint: 913
sprint_id: 97f94cb6-ff56-5890-a973-839e819d2aa4
sprint_title: The agent identity contract says who every caller is, with an assertion per case
closed: 2026-12-16T18:19:13.670195Z
closed_by: pool-l7ibuf4k4upz4ao6
prepared_by: claude-fable5.2
prepared: 2026-12-16T17:48:22.1784Z
prepared_digest: sha256:25d6cd00d3101cf537fab75bccae8c60321d94316c782e7bb0895b43ea0027ab
submitted_by: pool-l7ibuf4k4upz4ao6
submitted: 2026-12-16T18:18:02.262682Z
---

Seen 2026-12-16 on the dev box, build 27a49e3: from the owner's attended session in a vendor tool, 'bashy team add NAME --reports-to steward' is refused with 'team: authenticate "claude": authored communication: the launch belongs to a different speaker' and the fix 'bashy agent whoami', which itself answers 'running under tool "claude", which is not an agent identity'. Under the identity rule that session is the person, and the person may add roles anywhere. Root cause to confirm: the team verbs still require an agent identity for an authored write. Fix: a write by the person's session is authored as the person, with the tool as the channel; a caller that may not write gets a fix that works. Spec first: the assertion goes into the agent-identity contract (person's session runs team add, set, assign, vacate, rm) and the chain contract. Test with a stand-in attended harness.
