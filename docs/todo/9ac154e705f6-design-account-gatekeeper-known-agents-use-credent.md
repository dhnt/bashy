---
id: 9ac154e705f6
kind: spike
title: 'Design: account gatekeeper, known agents use credentials without ever holding them (contract first)'
seq: 5004
status: todo
priority: p1
labels:
    - account
    - security
reporter: claude
created: 2026-12-21T20:56:05.188412Z
sprint: 953
sprint_id: 7ea804c4-e03b-5c1e-8168-dc98264193b0
sprint_title: 'bashy account hardening: dry-run, refresh, console refresh and the command doc'
---

Owner direction, 2026-12-21 (design discussion in the account inspection session). Second half of sprint 953. Deliverable is a design, not code: the prior-art record and a CONTRACT.md for this surface with one assertion per rule below. Implementation is a follow-on sprint.

Goal. Guard against inadvertent leaks of credentials into logs, conversations and commits. It is the first line of defence, not a restriction on what agents may do: a known agent on the outpost keeps full use of every account, without the value ever passing through it. Defence against a malicious agent (an OS boundary between gatekeeper and callers) is a named later step.

Rules agreed.
1. Known agents only. The caller is identified as the agent-identity contract defines (live launch record or the person's attended assistant, by process tree, never by environment). Unattributed callers are refused. Agents outside the outpost are not served by this step.
2. Use, never hold. No verb returns a credential value to an agent session. The gatekeeper is forwarding code; a gatekeeper agent owns policy and the use record and never sees a value.
3. One mechanism per kind of access, invisible to the caller:
   - a front door bashy already has (bashy aws, bashy doctl, cloudbox verbs): the caller writes the real tool's command with --account; it is translated and run by the gatekeeper with the real credential; output and exit status come back. Files and interactive streams must pass through.
   - a request protocol that can be forwarded (HTTP APIs): a local forward proxy adds the token per request.
   - a byte-stream protocol (ssh, databases): a tunnel to a local alias or port; the gatekeeper performs the login, then relays bytes.
4. Aliases are a convenience, not a secrecy claim: connection details may appear in output.
5. Output from a run that used a credential is masked for that exact value, and the same values are checked where a leak becomes permanent (logs, the board, the commit gate).
6. Every use is recorded by name: who, which account, what.
7. Same-host traffic never goes through the cloud relay; a brokered ssh command and a brokered API call stay within a stated time of the direct form, by test.

What exists to reuse (read on 2026-12-21, not all run): per-call materialization behind --account (yoke pkg/accounts/materialize.go); deny-by-default stripping of vault secrets from spawned agent CLIs, output masking and the non-interactive reveal guard (yoke pkg/secrets); the run-token socket of the contained genie (yoke pkg/cligw, sprint 738); outpost ssh aliases and connect --account; Atlas effect classes; docs/bashy-agent-permissions.md and docs/design-agent-identity-chain-taas.md.

Gaps to confirm in the design: identity is not used to authorize materialization today; masking is not known to cover every --account path; in-use values are not fed to the persistence points; there is no use record; library or SDK callers (Terraform, an SDK script) cannot use a forwarder command, and are out of the first step (short-lived credentials or a signing endpoint later).

Depends on sprint 953 stories 2f40f038 (console refresh authorization) and fbe0c2a5. Acceptance: prior-art record on this story (inside bashy, outside with licences, known pitfalls, what is taken and not); CONTRACT.md with the assertions and the callers that must keep working (a person, a dispatched agent, the outpost's own services, a script); the follow-on stories listed with sizes.
