---
id: e4cd5e3f2b07
kind: story
title: Sign in a tool or service on a headless outpost from another outpost
seq: 4576
status: todo
priority: p1
labels:
    - fleet
    - onboarding
reporter: claude-fable5.2
created: 2026-12-15T21:59:20.414601Z
sprint: 955
sprint_id: b143bdd9-fa57-5553-a8a8-3dcdd43059f4
sprint_title: 'Reach any app or tool across outposts, owners and vendors: one reference, one gate, the view where the person is'
---

Owner request, 2026-12-15: 'we need to support remote signin for the tools and services, i.e. from the dev box for tools on a remote outpost' and 'this is general for headless outposts'.

General capability: a person signs in an agent tool or a service on any outpost that has no screen or browser, from wherever they are. The first use case is the owner's own second machine being prepared to serve sprint workers (Sprint 896).

What exists (checked 2026-12-15):
- each tool definition has a sign-in contract: the status check, the expected line, and a hint naming the vendor's own sign-in command (codex device code; muse device code; claude setup token; agy browser sign-in);
- 'bashy agent workers' reports each worker's sign-in state and never signs in;
- 'bashy agent verify --live' reports needs-auth;
- 'bashy toolbox signin NAME --no-browser' for registered services;
- a shell on a paired outpost of the same owner.

The gap: nothing joins them. Today an agent must find the installed binary's cache path on the remote outpost, run the vendor's sign-in there by hand and copy the link and code back to the person.

Just enough:
1. One verb: sign in TOOL (or a registered service) on OUTPOST. It runs the vendor's own headless sign-in from the tool's contract on that outpost, in the worker environment the contract names.
2. The link and code reach the person through the existing ask and approval path (board Needs-you, the assistant). The person opens the link on any device and confirms; nothing is typed on the outpost.
3. It then runs the contract's status check and reports ok or the reason.
4. The tool contract gains the headless sign-in command as data, per tool. A tool with no headless route says so with the fix.
5. needs-auth and the workers report name this verb as the fix.

Rules: the credential is created on the outpost that uses it and is never copied between outposts or through the hub; only the one-time link and code travel. Same owner's outposts only. Never an API key in place of a subscription sign-in.

Acceptance: sandbox test with a stand-in vendor tool on a headless stand-in outpost: sign-in started from another outpost, link and code delivered, an agent confirms for the person, status ok; a tool without a headless route fails with the fix named. Then once for real on the owner's Windows host.

Not in scope: storing or syncing credentials, a browser on the outpost.

## Proven by hand, 2026-12-15

On the owner's Windows host, started from the dev box through the remote shell:

| Tool | Vendor command | Result |
|---|---|---|
| codex | `login --device-auth` | signed in; `agent verify --live` answers ok |
| gh | `auth login --hostname github.com --git-protocol https --web`, stdin closed | signed in, scopes gist, read:org, repo |

Findings for the verb:
- the remote shell returns output only when the command ends, so a waiting sign-in shows nothing; the sign-in was run detached and its prompt read from a file;
- the agent had to find the managed binary's cache path to run the vendor command; the verb resolves it from the tool definition;
- gh's headless sign-in is not in any contract yet and belongs in the data with the others.
