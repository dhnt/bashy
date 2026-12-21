---
id: 200fcfa2ecdb
kind: task
title: 'Give the new dev machine the system access it needs (cloud providers, GitHub, the fleet): move or recreate, whichever fits'
seq: 4935
status: done
priority: p1
created: 2026-12-20T13:17:27.916256Z
assignee: claude-opus5.5
sprint: 947
sprint_id: e6a39621-5526-532e-9003-7bb2092f9921
sprint_title: 'First work on the new dev machine: secrets, four open defects and decisions, and the saved kb'
closed: 2026-12-21T11:39:33.341417Z
closed_by: claude-opus5.5
---

Owner, 2026-12-20, narrowing the scope: NOT all 99 vault entries move. Only system access is carried, when it is needed: the cloud providers (AWS, DigitalOcean), GitHub, and access to the fleet's own machines. For each one decide whether to move the existing credential or to create a new one on the new machine, whichever is more appropriate; creating a new one and revoking the old is the better default for a token or key that is easy to issue (a GitHub token, a cloud access key, an SSH key), and moving fits what cannot be reissued. Everything else in the old vault stays behind and is recreated only when a task needs it. Done with the owner present. Vendor tool sign-ins are made fresh on the new machine. The new machine pairs its outpost as itself.

## Accesses this machine needs, 2026-12-21 (list only: no credential searched for, read or printed)

The owner's default from the brief above: a token or key that is easy to issue is recreated on this machine and the old one revoked; only what cannot be reissued is moved. Each credential is the owner's, asked through `bashy ask` one at a time when the owner is ready, and kept in this machine's bashy vault (`bashy secret`), never in a file or a repository.

| # | Service | What for | Move or recreate | State on this machine now |
|---|---|---|---|---|
| 1 | GitHub (push to the umbrella and its submodules; `gh` for PRs and releases) | every delivery: review branches, pins, the umbrella | **keep / recreate if needed**: a new token through `bashy gh auth login`; the old machine's token revoked once this one is confirmed | **works already**: pushes over HTTPS all day today, through bashy's managed gh credential helper. Its helper path is pinned to a versioned bashy cache (`.../bashy/bin/gh/v2.102.0/gh`), which breaks when gh is upgraded: story d38d9beb (Sprint 949), not this one |
| 2 | Fleet machines: the gate host (Linux; gate-host test lanes), the Windows host, the release and test hosts | running the gate-host tests and releases from this machine | **recreate**: a new SSH key made on this machine, its public half authorized on each host through outpost (`bashy outpost ssh authorize add`) or the host's own route; the old machine's key removed from each host | **none yet**: no SSH key on this machine, so no host access. The supervisor runs the gate host today |
| 3 | DigitalOcean API (droplets for the test lanes; satellite provisioning) | creating and deleting test droplets; the shipped kb runbook "access DigitalOcean and AWS with vault-held credentials" | **recreate**: a new API token scoped to the right team (the runbook warns that doctl can act on the wrong team), old token revoked | **none** |
| 4 | AWS (Lightsail satellites; the budget guard) | satellite provisioning and teardown, within the monthly budget the runbook's guard enforces | **recreate**: a new access key for the same IAM user (or a narrower one), old key deactivated, then deleted | **none** |

Not carried, by the owner's narrowing: every other entry of the old vault stays behind and is recreated only when a task needs it.

Order I propose, by what unblocks work soonest: 2 (gate host, so this machine can run its own gate tests), then 1 only if gh is needed beyond what already works, then 3 and 4 when a task first needs a droplet or a satellite. Each is one `bashy ask` when the owner is ready. Nothing here waits: Sprint 947's other stories go on meanwhile.

## Row 2 done on this side; rows 1, 3, 4 deferred, 2026-12-21

- Row 2 (fleet SSH): the owner said yes. A new ED25519 key pair was made on this machine with bashy (host ssh-keygen registered as a bashy command, todo filed for a native verb). The private half is in the user's ssh folder, mode 0600, never printed or committed. Only the public half (comment new-dev-machine) was handed to the supervisor, who authorizes it on the gate host and gives the host alias and the route to the Linux lane. Closes when a connection from this machine succeeds.
- Rows 1, 3 and 4 (GitHub token, DigitalOcean, AWS): deferred until a task needs them, per the owner's narrowing. GitHub already works through the managed gh helper; DigitalOcean and AWS are asked through bashy ask, one at a time, when a task first needs a droplet or a satellite.

## Row 2 done, 2026-12-21

The supervisor authorized the new public key on the gate host. From this machine, a connection with the new key succeeds: the gate host's Linux lane answered a harmless command (`uname -a`, rc 0). The server's host key was checked against the fingerprint the supervisor gave before first use, and only that key is trusted. The connection facts live only in this machine's user ssh config under a role alias; the system ssh is registered as a bashy command and used only as that command. Heavy runs on the lane take a bashy claim first. Rows 1, 3 and 4 stay deferred until a task needs them, per the owner's narrowing.
