---
id: 01a2956a-38df-7288-9b76-f36a6258d6e3
seq: 94
form: page
type: runbook
title: 'Reach an agent on another outpost on the same LAN: sphere, SSH and MCP'
description: 'Which route to use from one host to another on a LAN: bashy sphere for messages and pooled inference (preferred), a bashy command over the outpost''s SSH for steering a session, and the MCP endpoint through a forwarded port'
tags:
    - outpost
    - sphere
    - ssh
    - mcp
    - chat
    - lan
status: candidate
evidence: 'observed 2026-12-20 on one paired outpost: listeners, help text; SSH route pieces each used; not tested end to end from a second host'
source:
    tool: claude
created: "2026-12-20T21:44:56Z"
---

Recorded 2026-12-20 from one paired outpost (macOS). Routes 1 and 2 were read
from the running services and from help text; route 1's pieces were each used
that day, but none was tested end to end from a second host. Check on your
own hosts before relying on it.

## Question

Can an agent session on one outpost be reached, by CLI or MCP, from another
host on the same LAN?

Yes. Which route depends on what you want to do.

| You want to | Use | Works without the hosted relay |
|---|---|---|
| send an agent or person a message | `bashy sphere chat` (same as `bashy peer chat`) | yes, peer-direct |
| share models and compute | `bashy sphere pool`, `bashy sphere shard` | yes |
| list, steer or start an agent session on the other host | a bashy command run there over SSH | yes, on the LAN |
| call the other host's MCP endpoint | the same SSH connection, with a forwarded port | yes |

## Preferred: bashy sphere

Owner direction (2026-12-20): `bashy sphere` is the preferred way for one
host to reach another. It is the peer-direct tier: hosts talk to each other
over the mesh with no control plane in between.

What it does today: `mesh`, `shard`, `pool`, `peers`, `chat`, `status`. That
covers messages and pooled inference. It does not yet run a command or steer
a live session on a peer, so for control use the SSH route below until it
does.

    bashy sphere status
    bashy sphere peers
    bashy sphere chat ...

## Control today: a bashy command over SSH

A paired outpost runs its own SSH server on port 2222, on every interface.
From the other host:

    ssh -p 2222 "$USER@$PEER_HOST" "bashy chat sessions"
    ssh -p 2222 "$USER@$PEER_HOST" "bashy chat steer SESSION-ID 'instruction' --enter"
    ssh -p 2222 "$USER@$PEER_HOST" "bashy chat -m 'one-shot instruction' --agent AGENT"

- `bashy outpost ssh-config` prints SSH config stanzas for the hosts on your
  account, so a short host name works.
- Access needs your key on that host, or the host unlocked first with
  `bashy outpost connect HOST`. An unlock expires after about an hour.
- For a bulk copy on a LAN use plain `ssh` to the host's local name.
  `bashy outpost ssh` can fall back to the hosted relay when the direct path
  is refused; a 3.7 GB copy moved nothing in 8 minutes that way.

## MCP

The outpost's MCP endpoint listens on loopback only (port 17777) and needs a
bearer token. Another host cannot connect to it directly.

- Forward it over SSH (local forwarding is allowed by default):
  `ssh -p 2222 -L 17777:127.0.0.1:17777 "$USER@$PEER_HOST"`, then point the
  MCP client at `http://127.0.0.1:17777/mcp/`.
- The token is printed on the peer by `bashy outpost mcp endpoint`. Treat it
  as a credential: never paste it into a chat, a commit or a log.
- `bashy outpost remote login NAME` caches another outpost's credentials,
  and `--remote NAME` then targets it. Read from help text only; not run.

## Traps

- A quoted remote command to a Windows host passes through the Windows-side
  shell first, which expands `$var` before the Linux shell sees it. Put the
  script in a file on the host and run the file.
- Always give a remote command its own time limit and `< /dev/null`; a
  client can stay alive after the remote command has finished.
