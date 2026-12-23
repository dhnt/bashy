---
id: 9ac154e705f6
kind: feature
title: 'Design: every external connection goes through a registered bashy command, so agents use credentials without holding them'
seq: 5004
status: done
priority: p1
labels:
    - account
    - security
reporter: claude
created: 2026-12-21T20:56:05.188412Z
assignee: agy-gemini4-carbon
sprint: 953
sprint_id: 7ea804c4-e03b-5c1e-8168-dc98264193b0
sprint_title: 'bashy account: fix the inspection findings, then the registered-command rule for credentials'
depends:
    - 2f40f0381977
    - fbe0c2a50214
points: 5
closed: 2026-12-23T20:46:22.030402Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T20:46:03.653532Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

A short CONTRACT.md and dag.md for the account surface, with the rule in plain words, the callers that must keep working (a person, a dispatched agent, the outpost's own services, a script), and assertions for checks 1 and 2 only:
1. A command run with --account never prints that account's value, one case per path that takes --account.
2. In an agent session the vault values are stripped and the verbs that reveal a value are refused; list any verb that still returns one.
A gap the checks find is fixed here only if it is small; otherwise it becomes one backlog todo.
Cut: checks 3, 4 and 5 (scanning logs, board and commits; the use record; the list of unregistered services). They stay below as backlog material.

## Original scope (background only)

Owner direction, 2026-12-21 (design discussion in the account inspection session), simplified the same day. Second half of sprint 953. Deliverable is a short contract and the checks below, not a new mechanism.

Goal. Guard against inadvertent leaks of credentials into logs, conversations and commits, without restricting what agents on the outpost may do.

The rule. Every connection to an external service (AWS, DigitalOcean, cloudbox, an ssh host, a database) goes through a registered bashy command that takes --account. Only that command turns the reference into a value, for one call, in its own process; no verb returns a value to an agent session. A tool with no bashy command yet is registered with bashy commands add, not run with a raw credential. This is what bashy aws, bashy doctl and connect --account already do (yoke pkg/accounts/materialize.go), so no gatekeeper service, tunnel or proxy is built for this step.

Considered and set aside for now: a separate gatekeeper process, tunnels and a forward proxy. They matter for defence against a malicious agent on the same host (an OS boundary) and for library or SDK callers (Terraform, an SDK script); both are later steps, to be opened only on a real case.

What the design story must confirm, each by a test:
1. Output masking covers every --account path, not only secret exec: a command run with an account never prints that account's value (yoke pkg/secrets masking exists; coverage per path is not checked).
2. The raw paths stay closed in an agent session: vault secrets are stripped from spawned agent CLIs by default and plaintext reveal verbs are refused when non-interactive (both exist in yoke pkg/secrets; confirm, and list any verb that still returns a value, such as account resolve --for).
3. The in-use values are checked where a leak becomes permanent: logs, the board and the commit gate.
4. Every use is recorded by name: who, which account, which command.
5. Which external services agents reach today without a registered command; each becomes a small story.

Depends on sprint 953 stories 2f40f038 (console refresh authorization) and fbe0c2a5. Acceptance: a CONTRACT.md for the account surface stating the rule with one assertion per item above and the callers that must keep working (a person, a dispatched agent, the outpost's own services, a script); a short prior-art note (inside bashy, the outside common practice, known pitfalls); follow-on stories only for gaps the checks find.
